package com.classroom.ksh.controller;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.enums.MarkVisibility;
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.enums.SubmissionStatus;
import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.model.ClassroomsModel;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.model.PercentageOnlyModel;
import com.classroom.ksh.model.ScoresModel;
import com.classroom.ksh.model.SubmissionsModel;
import com.classroom.ksh.model.TotalScoresOnlyModel;
import com.classroom.ksh.service.interfaces.AnnouncementsServiceInterface;
import com.classroom.ksh.service.interfaces.AssignmentsServiceInterface;
import com.classroom.ksh.service.interfaces.AttachmentsServiceInterface;
import com.classroom.ksh.service.interfaces.ClassroomsServiceInterface;
import com.classroom.ksh.service.interfaces.LoginServiceInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.interfaces.SubmissionsServiceInterface;
import com.classroom.ksh.service.interfaces.UsersServiceInterface;
import com.classroom.ksh.service.utils.RandomString;
import com.classroom.ksh.service.utils.SaveImgUtil;
import com.classroom.ksh.viewentity.VUserlist;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class ClassroomsController {
	
	private final ClassroomsServiceInterface classService;
	private final MembershipsServiceInterface memberService;
	private final AnnouncementsServiceInterface announcementService;
	private final AssignmentsServiceInterface assignmentService;
	private final UsersServiceInterface userSerivce;
	private final SaveImgUtil saveImgUtil;
	private final LoginServiceInterface loginService;
	private final SubmissionsServiceInterface submissionService;
	private final AttachmentsServiceInterface attachService;
	
	@GetMapping("/classrooms/create") 
	public String classroomsCreate(Model model) {
		ClassroomsModel classroom = new ClassroomsModel();
		classroom.setMarkVisibility(MarkVisibility.ALLHIDDEN);

		model.addAttribute("classroom", classroom);
		model.addAttribute("contentPage", "classrooms/create.jsp");
		return "layout";
	}
	
	@PostMapping("/classrooms/create")
	public String classroomsCreate(@ModelAttribute("classroom")@Validated ClassroomsModel classroom, BindingResult bindingResult, @RequestParam(value = "bannerPart", required = false) Part bannerPart, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		if(bindingResult.hasErrors()) {
			model.addAttribute("contentPage", "classrooms/create.jsp");
			return "layout";
		}
		
		String studentCode = RandomString.generate();
		while(classService.getByStudentCode(studentCode) != null) {
			studentCode = RandomString.generate();
		}
		classroom.setStudentCode(studentCode);
		
		String teacherCode = RandomString.generate();
		while(classService.getByTeacherCode(teacherCode) != null) {
			teacherCode = RandomString.generate();
		}
		classroom.setTeacherCode(teacherCode);
		
		if (bannerPart != null && bannerPart.getSize() > 0) {
		    classroom.setClassroomBannerPath(saveImgUtil.saveImgFile(bannerPart));
		} else {
			classroom.setClassroomBannerPath("banner-" + RandomString.randomOneToTwelve() + ".png");
		}
		
		classroom.setCreatedBy(login.getUserId());
		classService.saveClassroom(classroom);
		return "redirect:/classroomnew?teachercode=" + teacherCode;
	}
	
	@GetMapping("/classroomnew")
	public String classroomsNew(@RequestParam("teachercode") String code, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = new MembershipsModel();
		member.setClassroomId(classService.getByTeacherCode(code).getClassroomId());
		member.setUserId(login.getUserId());
		member.setRole(MembershipRole.OWNER);
		member.setStatus(MembershipStatus.NORMAL);
		memberService.saveMembership(member);
		return "redirect:/home";
	}
	
	@PostMapping("/classrooms/reroll")
	public String classroomsReroll(@RequestParam("classroomId") String classroomId, @RequestParam("password") String password, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		
		if(!member.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You can't reroll code for that classroom.");
		}
		
		if(!loginService.validatePassword(login.getPassword(), password)) {
			throw new NotAllowedException("Wrong Password Entered.");
		}
		
		ClassroomsModel classroom = classService.getByClassroomId(classroomId);
		String studentCode = RandomString.generate();
		while(classService.getByStudentCode(studentCode) != null) {
			studentCode = RandomString.generate();
		}
		classroom.setStudentCode(studentCode);
		
		String teacherCode = RandomString.generate();
		while(classService.getByTeacherCode(teacherCode) != null) {
			teacherCode = RandomString.generate();
		}
		classroom.setTeacherCode(teacherCode);
		
		classService.updateClassroom(classroom);
		return "redirect:/classrooms/edit?id=" + classroom.getClassroomId();
		
	}
	
	@GetMapping("/classrooms")
	public String classrooms(@RequestParam("id") String id, HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), id);
		
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("You are banned from that Classroom.");
		}
		
		List<VUserlist> users = new ArrayList<VUserlist>();
		for(MembershipsModel members : memberService.getByClassroomId(id)) {
			users.add(userSerivce.getUserListViewByMembershipId(members.getMembershipId()));
		}
		
		ClassroomsModel klass = classService.getByClassroomId(id);
		
		model.addAttribute("users", users);
		model.addAttribute("assignments", assignmentService.getByClassroomId(id));
		model.addAttribute("announcements", announcementService.getByClassroomId(id));
		model.addAttribute("member", member);
		model.addAttribute("classroom", klass);
		List<ScoresModel> scoreList = classService.getClassroomScores(id);
		
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			
			if(klass.getMarkVisibility().equals(MarkVisibility.ALLSHOWN)) {
				
				model.addAttribute("scores", scoreList);
				
			} else if(klass.getMarkVisibility().equals(MarkVisibility.TOTALHIDDEN)) {
				
				List<TotalScoresOnlyModel> totalMarks = new ArrayList<TotalScoresOnlyModel>();
				for(ScoresModel score : scoreList) {
					TotalScoresOnlyModel totalScore = new TotalScoresOnlyModel();
					totalScore.setMembershipId(score.getMembershipId());
					totalScore.setTotalMarks(score.getTotalMarks());
					totalScore.setTotalMaxScore(score.getTotalMaxScore());
					totalMarks.add(totalScore);
				} 
				
				model.addAttribute("scores", totalMarks);
			} else if(klass.getMarkVisibility().equals(MarkVisibility.TOTALSHOWN)) {
				
				List<PercentageOnlyModel> totalMarks = new ArrayList<PercentageOnlyModel>();
				for(ScoresModel score : scoreList) {
					PercentageOnlyModel percentage = new PercentageOnlyModel();
					percentage.setMembershipId(score.getMembershipId());
					
					totalMarks.add(percentage);
				} 
				
				model.addAttribute("scores", totalMarks);
			}
			
			model.addAttribute("contentPage", "classrooms/view-student.jsp");
		}
		
		else if(member.getRole().equals(MembershipRole.OWNER)) {
			model.addAttribute("scores", scoreList);
			model.addAttribute("contentPage", "classrooms/view-owner.jsp");
		}
		
		else if(member.getRole().equals(MembershipRole.TEACHER)) {
			model.addAttribute("scores", scoreList);
			model.addAttribute("contentPage", "classrooms/view-teacher.jsp");
		}
		return "layout";
	}
	
	@GetMapping("/classrooms/join")
	public String classroomsJoin(@RequestParam("code") String code, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		
		ClassroomsModel studentClass = classService.getByStudentCode(code);
		ClassroomsModel teacherClass = classService.getByTeacherCode(code);
		
		if(studentClass != null) {
			if(studentClass.getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
				throw new NotAllowedException("You are already in that Class.");
			}
			MembershipsModel unjoinedMember = memberService.getUnjoinedByUserIdAndClassroomId(login.getUserId(), studentClass.getClassroomId());
			if (unjoinedMember != null) {
				if(unjoinedMember.getRole().equals(MembershipRole.TEACHER)) {
					unjoinedMember.setRole(MembershipRole.STUDENT);
					memberService.changeRole(unjoinedMember);
				}
			    memberService.rejoinClassroom(unjoinedMember);
			    return "redirect:/classrooms?id=" + studentClass.getClassroomId();
			}
			MembershipsModel member = memberService.getByUserIdAndClassroomIdWithoutCheck(login.getUserId(), studentClass.getClassroomId());
			if (member != null) {
			    throw new NotAllowedException("You are already in that Class.");
			}
			member = new MembershipsModel();
			member.setClassroomId(studentClass.getClassroomId());
			member.setUserId(login.getUserId());
			member.setRole(MembershipRole.STUDENT);
			member.setStatus(MembershipStatus.NORMAL);

			memberService.saveMembership(member);

			return "redirect:/classrooms?id=" + studentClass.getClassroomId();
		}
		
		
		if(teacherClass != null) {
			if(teacherClass.getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
				throw new NotAllowedException("You are already in that Class.");
			}
			MembershipsModel unjoinedMember = memberService.getUnjoinedByUserIdAndClassroomId(login.getUserId(), teacherClass.getClassroomId());
			if(unjoinedMember != null) {
				if(unjoinedMember.getRole().equals(MembershipRole.STUDENT)) {
					unjoinedMember.setRole(MembershipRole.TEACHER);
					memberService.changeRole(unjoinedMember);
				}
				memberService.rejoinClassroom(unjoinedMember);
				return "redirect:/classrooms?id=" + teacherClass.getClassroomId();
			}
			MembershipsModel member = memberService.getByUserIdAndClassroomIdWithoutCheck(login.getUserId(), teacherClass.getClassroomId());
			if(member == null) {
				member = new MembershipsModel();
			} else {
				throw new NotAllowedException("You are already in that Class.");
			}
			member.setClassroomId(teacherClass.getClassroomId());
			member.setUserId(login.getUserId());
			member.setRole(MembershipRole.TEACHER);
			member.setStatus(MembershipStatus.NORMAL);
			memberService.saveMembership(member);
			
			String teacherCode = RandomString.generate();
			while(classService.getByTeacherCode(teacherCode) != null) {
				teacherCode = RandomString.generate();
			}
			teacherClass.setTeacherCode(teacherCode);
			classService.updateClassroom(teacherClass);
			return "redirect:/classrooms?id=" + teacherClass.getClassroomId();
		}
				throw new ResourceNotFoundException("Classroom");
	}
	
	@GetMapping("/classrooms/edit")
	public String classroomsEdit(@RequestParam("id") String id, HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel editor = memberService.getByUserIdAndClassroomId(login.getUserId(), id);
		if(!editor.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You can't edit this Classroom.");
		}
		
		model.addAttribute("classroom", classService.getByClassroomId(id));
		model.addAttribute("contentPage", "classrooms/edit.jsp");
		return "layout";
	}
	
	@PostMapping("/classrooms/edit")
	public String classroomsEdit(@ModelAttribute("classroom") @Validated ClassroomsModel classroom, BindingResult bindingResult, @RequestParam(value = "bannerPart", required = false) Part bannerPart, @RequestParam("removeBanner") boolean removeBanner, HttpSession session, Model model) {
	    LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
	    MembershipsModel editor = memberService.getByUserIdAndClassroomId(login.getUserId(), classroom.getClassroomId());
	    if (!editor.getRole().equals(MembershipRole.OWNER)) {
	        throw new NotAllowedException("You can't edit this Classroom.");
	    }

	    if (bindingResult.hasErrors()) {
	        model.addAttribute("contentPage", "classrooms/edit.jsp");
	        return "layout";
	    }

	    ClassroomsModel existing = classService.getByClassroomId(classroom.getClassroomId());
	    existing.setName(classroom.getName());
	    existing.setDescription(classroom.getDescription());
	    existing.setSubject(classroom.getSubject());
	    existing.setMarkVisibility(classroom.getMarkVisibility());

	    if (bannerPart != null && bannerPart.getSize() > 0) {
	        existing.setClassroomBannerPath(saveImgUtil.saveImgFile(bannerPart));
	    } else if (removeBanner) {
	        existing.setClassroomBannerPath(null);
	    }

	    classService.updateClassroom(existing);

	    return "redirect:/classrooms/edit?id=" + existing.getClassroomId();
	}
	
	@PostMapping("/classrooms/archive")
	public String classroomsArchive(@RequestParam("id") String id, @RequestParam("password") String password, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel archiver = memberService.getByUserIdAndClassroomId(login.getUserId(), id);
		if(!archiver.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You can't archive this Classroom.");
		}
		ClassroomsModel klass = classService.getByClassroomId(id);
		if(klass.getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new NotAllowedException("This Classroom is already Archived.");
		}
		if(!loginService.validatePassword(login.getPassword(), password)) {
			throw new NotAllowedException("Wrong Password Entered.");
		}
		
		List<AssignmentsModel> assignments = assignmentService.getByClassroomId(id);
		List<MembershipsModel> members = memberService.getByClassroomId(id);
		
		for(AssignmentsModel assign : assignments) {
			for(MembershipsModel member : members) {
				if(member.getRole().equals(MembershipRole.STUDENT)) {
					if(submissionService.getSpecificSubmissions(assign.getAssignmentId(), member.getMembershipId()) == null) {
						SubmissionsModel sub = submissionService.autoGenSubmission(assign.getAssignmentId(), member.getMembershipId(), assign.getMembershipId());
						submissionService.saveSubmission(sub);
					}
				}
			}
			
			assignmentService.addAssignment(assign);
		}
		
		klass.setClassroomStatus(ClassroomStatus.ARCHIVED);
		classService.changeStatus(klass);
		return  "redirect:/classrooms/archived/view?id=" + id;
	}
	
	@PostMapping("/classrooms/unarchive")
	public String classroomsUnarchive(@RequestParam("id") String id, @RequestParam("password") String password, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel archiver = memberService.getByUserIdAndClassroomId(login.getUserId(), id);
		if(!archiver.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You can't unarchive this Classroom.");
		}
		ClassroomsModel klass = classService.getArchivedByClassroomId(id);
		if(!klass.getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new NotAllowedException("This Classroom is not Archived.");
		}
		if(!loginService.validatePassword(login.getPassword(), password)) {
			throw new NotAllowedException("Wrong Password Entered.");
		}
		
		List<AssignmentsModel> assignments = assignmentService.getByClassroomId(id);
		List<MembershipsModel> members = memberService.getByClassroomId(id);
		
		for(AssignmentsModel assign : assignments) {
			for(MembershipsModel memberModel : members) {
				 SubmissionsModel specificSubmission = submissionService.getSpecificSubmissions(assign.getAssignmentId(), memberModel.getMembershipId());
				 if(specificSubmission != null) {
					 if(specificSubmission.getStatus().equals(SubmissionStatus.AUTOSUBMITTED)) {
						submissionService.permDeleteSubmission(specificSubmission);
					 }
				 }
			 }
			
			
			 assign.setClassroomId(id);
			 assign.setIsOpen(true);
			 assignmentService.updateAssignment(assign);
		}
		
		klass.setClassroomStatus(ClassroomStatus.NORMAL);
		classService.changeStatus(klass);
		return  "redirect:/classrooms?id=" + id;
	}
	
	
	@PostMapping("/classrooms/unjoin")
	public String classroomsUnjoin(@RequestParam("classroomId") String classroomId, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("You can't unjoin from this Classroom.");
		}
		
		if(member.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You can't unjoin from this Classroom.");
		}
		
		memberService.unjoinClassroom(member);
		return "redirect:/home";
	}
	
	@GetMapping("/classrooms/archived")
	public String classroomsArchiveList(Model model, HttpSession session) {
		LoginModel loginModel = (LoginModel) session.getAttribute("loggedInUser");
		
		List<ClassroomsModel> enrolled = new ArrayList<>();
        for (MembershipsModel member : memberService.getByMembershipRole(loginModel.getUserId(), MembershipRole.STUDENT)) {
        	ClassroomsModel classroom = classService.getArchivedByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
        	enrolled.add(classroom);
        }

        List<ClassroomsModel> teaching = new ArrayList<>();

        for (MembershipsModel member : memberService.getByMembershipRole(loginModel.getUserId(), MembershipRole.TEACHER)) {
        	ClassroomsModel classroom = classService.getArchivedByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
            teaching.add(classroom);
        }

        for (MembershipsModel member : memberService.getByMembershipRole(loginModel.getUserId(), MembershipRole.OWNER)) {
        	ClassroomsModel classroom = classService.getArchivedByClassroomIdForList(member.getClassroomId());
            if(classroom == null) {continue;}
            teaching.add(classroom);
        }
        
        model.addAttribute("enrolled", enrolled);
        model.addAttribute("teaching", teaching);
        model.addAttribute("contentPage", "classrooms/archive-list.jsp");
        return "layout";
		
	}
	
	@GetMapping("/classrooms/archived/view")
	public String classroomsArchive(@RequestParam("id") String classroomId, HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("You are banned from that Classroom.");
		}
		
		List<VUserlist> users = new ArrayList<VUserlist>();
		for(MembershipsModel members : memberService.getByClassroomId(classroomId)) {
			users.add(userSerivce.getUserListViewByMembershipId(members.getMembershipId()));
		}
		
		ClassroomsModel klass = classService.getArchivedByClassroomId(classroomId);
		
		model.addAttribute("users", users);
		
		List<AssignmentsModel> assignments = assignmentService.getByClassroomId(classroomId);
		List<AttachmentsModel> attachAssign = new ArrayList<AttachmentsModel>();
		
		for(AssignmentsModel assign : assignments) {
			attachAssign.addAll(attachService.getByAssignmentId(assign.getAssignmentId()));
		}
		
		model.addAttribute("assignments", assignments);
		model.addAttribute("attachAssign", attachAssign);
		
		List<AnnouncementsModel> announcements = announcementService.getByClassroomId(classroomId);
		List<AttachmentsModel> attachAnnounce = new ArrayList<AttachmentsModel>();
		
		for(AnnouncementsModel announce : announcements) {
			attachAnnounce.addAll(attachService.getByAnnouncementId(announce.getAnnouncementId()));
		}
		
		model.addAttribute("announcements", announcements);
		model.addAttribute("attachAnnounce", attachAnnounce);
		
		model.addAttribute("member", member);
		model.addAttribute("classroom", klass);
		List<ScoresModel> scoreList = classService.getClassroomScores(classroomId);
		
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			
			if(klass.getMarkVisibility().equals(MarkVisibility.ALLSHOWN)) {
				
				model.addAttribute("scores", scoreList);
				
			} else if(klass.getMarkVisibility().equals(MarkVisibility.TOTALSHOWN)) {
				
				List<TotalScoresOnlyModel> totalMarks = new ArrayList<TotalScoresOnlyModel>();
				for(ScoresModel score : scoreList) {
					TotalScoresOnlyModel totalScore = new TotalScoresOnlyModel();
					totalScore.setMembershipId(score.getMembershipId());
					totalScore.setTotalMarks(score.getTotalMarks());
					totalScore.setTotalMaxScore(score.getTotalMaxScore());
					totalMarks.add(totalScore);
				} 
				
				model.addAttribute("scores", totalMarks);
			} else if(klass.getMarkVisibility().equals(MarkVisibility.TOTALHIDDEN)) {
				
				List<PercentageOnlyModel> totalMarks = new ArrayList<PercentageOnlyModel>();
				for(ScoresModel score : scoreList) {
					PercentageOnlyModel percentage = new PercentageOnlyModel();
					percentage.setMembershipId(score.getMembershipId());
					
					totalMarks.add(percentage);
				} 
				
				model.addAttribute("scores", totalMarks);
			}
			
			model.addAttribute("contentPage", "classrooms/archive-view-student.jsp");
		}
		
		else if(member.getRole().equals(MembershipRole.OWNER)) {
			for(AssignmentsModel assign : assignments) {
				List<SubmissionsModel> submissions = submissionService.getByAssignmentId(assign.getAssignmentId());
				List<AttachmentsModel> attachSubmit = new ArrayList<AttachmentsModel>();
				
				for(SubmissionsModel submit : submissions) {
					attachAssign.addAll(attachService.getBySubmissionId(submit.getSubmissionId()));
				}
				
				model.addAttribute("submissions", submissions);
				model.addAttribute("attachSubmit", attachSubmit);
			}
			
			model.addAttribute("scores", scoreList);
			model.addAttribute("contentPage", "classrooms/archive-view-owner.jsp");
		}
		
		else if(member.getRole().equals(MembershipRole.TEACHER)) {
			for(AssignmentsModel assign : assignments) {
				List<SubmissionsModel> submissions = submissionService.getByAssignmentId(assign.getAssignmentId());
				List<AttachmentsModel> attachSubmit = new ArrayList<AttachmentsModel>();
				
				for(SubmissionsModel submit : submissions) {
					attachAssign.addAll(attachService.getBySubmissionId(submit.getSubmissionId()));
				}
				
				model.addAttribute("submissions", submissions);
				model.addAttribute("attachSubmit", attachSubmit);
			}
			model.addAttribute("scores", scoreList);
			model.addAttribute("contentPage", "classrooms/archive-view-teacher.jsp");
		}
		return "layout";
	}

}
