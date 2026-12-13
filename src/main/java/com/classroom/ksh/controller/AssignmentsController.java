package com.classroom.ksh.controller;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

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
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.SubmissionStatus;
import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.model.CommentsModel;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.model.SubmissionsModel;
import com.classroom.ksh.service.interfaces.AssignmentsServiceInterface;
import com.classroom.ksh.service.interfaces.AttachmentsServiceInterface;
import com.classroom.ksh.service.interfaces.ClassroomsServiceInterface;
import com.classroom.ksh.service.interfaces.CommentsServiceInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.interfaces.SubmissionsServiceInterface;
import com.classroom.ksh.service.utils.SaveFileUtil;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class AssignmentsController {
	
	private final AssignmentsServiceInterface assignService;
	private final AttachmentsServiceInterface attachService;
	private final CommentsServiceInterface commentService;
	private final MembershipsServiceInterface memberService;
	private final SaveFileUtil saveFileUtil;
	private final SubmissionsServiceInterface submissionService;
	private final ClassroomsServiceInterface classService;

	@GetMapping("/assignments/create")
	public String assignmentsCreate(@RequestParam("classroomId") String classroomId, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You're a Student, you can't create nor edit Assignments");
		}
		
		//Carry this field as hidden
		model.addAttribute("classroomId", classroomId);
		
		model.addAttribute("assignment", new AssignmentsModel());
		model.addAttribute("contentPage", "assignments/create.jsp");
		return "layout";
	}
	
	@PostMapping("/assignments/create")
	public String assignmentsCreate(@ModelAttribute("assignment")@Validated AssignmentsModel assignment, BindingResult bindingResult, @RequestParam("classroomId") String classroomId, @RequestParam(value = "attachments", required = false) List<Part> attachments, HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(bindingResult.hasErrors()) {
			model.addAttribute("classroomId", classroomId);
			model.addAttribute("assignment", assignment);
			model.addAttribute("contentPage", "assignments/create.jsp");
			return "layout";
		}
		
		String assignmentId = UUID.randomUUID().toString();
		
		assignment.setAssignmentId(assignmentId);
		assignment.setMembershipId(member.getMembershipId());
		assignService.saveAssignment(assignment);
		
		if (attachments != null) {
	        for (Part attach : attachments) {
	            if (attach != null && attach.getSize() > 0) {
	            	AttachmentsModel attachment = new AttachmentsModel();
	            	attachment.setFilename(attach.getSubmittedFileName());
	            	attachment.setFilepath(saveFileUtil.saveFile(attach));
	            	attachment.setAssignmentId(assignmentId);
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		return "redirect:/classrooms?id=" + classroomId;
	}
	
	@GetMapping("/assignments/edit")
	public String assignmentsEdit(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You're a Student, you can't create nor edit Assignments");
		}
		if(!assign.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't edit that Assignment.");
		}
		
		System.out.println(attachService.getByAssignmentId(id));
		model.addAttribute("attachments", attachService.getByAssignmentId(id));
		model.addAttribute("assignment", assign);
		model.addAttribute("contentPage", "assignments/edit.jsp");
		return "layout";
	}
	
	@PostMapping("/assignments/edit")
	public String assignmentsEdit(@ModelAttribute("assignment")@Validated AssignmentsModel assign, BindingResult bindingResult, @RequestParam(value = "removedattachements", required = false) List<String> removedAttachmentIds, @RequestParam(value = "newattachments", required = false) List<Part> newAttachments, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(bindingResult.hasErrors()) {
			model.addAttribute("attachments", attachService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("contentPage", "assignments/edit.jsp");
			return "layout";
		}
		
		int remainingAttachments = attachService.getByAssignmentId(assign.getAssignmentId()).size() - (removedAttachmentIds == null ? 0 : removedAttachmentIds.size());
		int newAttachmentCount = 0;
		if (newAttachments != null) {
			for (Part attach : newAttachments) {
				if (attach != null && attach.getSize() > 0) {
					newAttachmentCount++;
				}
			}
		}
		
		if (remainingAttachments + newAttachmentCount > 5) {
			model.addAttribute("attachments", attachService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("contentPage", "assignments/edit.jsp");
			return "layout";
		}
		
		assign.setMembershipId(member.getMembershipId());
		assignService.updateAssignment(assign);
		
		if (removedAttachmentIds != null) {
		    for (String attachmentId : removedAttachmentIds) {
		        AttachmentsModel attachModel = attachService.getByAttachmentId(attachmentId);
		        if (attachModel != null) {
		            attachService.permDeleteAttachment(attachModel);
		        }
		    }
		}
		
		if(newAttachments != null) {
	        for(Part attach : newAttachments) {
	            if(attach != null && attach.getSize() > 0) {
	            	AttachmentsModel attachment = new AttachmentsModel();
	            	attachment.setFilename(attach.getSubmittedFileName());
	            	attachment.setFilepath(saveFileUtil.saveFile(attach));
	            	attachment.setAssignmentId(assign.getAssignmentId());
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		
		return "redirect:/classrooms?id=" + assign.getClassroomId();
	}
	
	@GetMapping("/assignments/delete")
	public String assignmentDelete(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are not a teacher, you can't delete an Assignment.");
		}
		if(!member.getRole().equals(MembershipRole.OWNER) && !assign.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Delete that Assignment.");
		}
		
		model.addAttribute("item", "Assignment");
		model.addAttribute("link", "assignments");
		model.addAttribute("classroomId", assign.getClassroomId());
		model.addAttribute("id", id);
		model.addAttribute("contentPage", "common/delete.jsp");
		return "layout";
	}
	
	@PostMapping("/assignments/delete")
	public String assignmentsDelete(@RequestParam("id") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		assign.setDeletedBy(memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId()).getMembershipId());
		assignService.deleteAssignment(assign);
		return "redirect:/classrooms?id=" + assign.getClassroomId();
	}
	
	@PostMapping("/assignments/permdelete")
	public String assignemntsPermdelete(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are not a teacher, you can't delete an Assignment.");
		}
		if(!member.getRole().equals(MembershipRole.OWNER) && !assign.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Delete that Assignment.");
		}
		
		assignService.permDeleteAssignment(assign);
		return "redirect:/trash";
	}
	
	@PostMapping("/assignments/recover") 
	public String assignmentsRecover(@RequestParam("id") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are not a teacher, you can't recover an Assignment.");
		}
		if(!member.getRole().equals(MembershipRole.OWNER) && !assign.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Recover that Assignment.");
		}
		
		assignService.recoverAssignment(assign);
		return "redirect:/trash";
	}
	
	@GetMapping("/assignments/teacher")
	public String assignmentsTeachers(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
		if(member.getRole().equals(MembershipRole.STUDENT)) {
			return "redirect:/assignments?id =" + id;
		}
		
		model.addAttribute("attachments", attachService.getByAssignmentId(id));
		model.addAttribute("comments", commentService.getListModelByAssignmentId(id));
		model.addAttribute("privateComments", commentService.getListModelPrivateByAssignmentId(id));
		model.addAttribute("currentMembershipId", member.getMembershipId());

		model.addAttribute("submission", submissionService.getByAssignmentId(id));
		model.addAttribute("assignment", assign);
		model.addAttribute("contentPage", "assignments/view-teacher.jsp");
		return "layout";
	}
	
	@GetMapping("/assignments")
	public String assignments(@RequestParam("id") String id, Model model, HttpSession session) {
	    LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
	    AssignmentsModel assign = assignService.getByAssignmentId(id);
	    MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
	    if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Assignment");
		}
	    if (member.getRole().equals(MembershipRole.TEACHER) || member.getRole().equals(MembershipRole.OWNER)) {
	        return "redirect:/assignments/teacher?id=" + id;
	    }
	    
	    SubmissionsModel submission = submissionService.getSpecificSubmissions(assign.getAssignmentId(), member.getMembershipId());
	    if(submission != null) {
	    	return "redirect:/submissions/edit?id=" + submission.getSubmissionId();
	    }

	    model.addAttribute("attachments", attachService.getByAssignmentId(id));
	    model.addAttribute("comments", commentService.getListModelByAssignmentId(id));
	    model.addAttribute("privateComments", commentService.getListModelPrivateByAssignmentId(id));

	    model.addAttribute("currentMembershipId", member.getMembershipId());

	    model.addAttribute("submission", new SubmissionsModel());
	    model.addAttribute("assignment", assign);
	    model.addAttribute("contentPage", "assignments/view-student.jsp");
	    return "layout";
	}
	
	
	@GetMapping("/assignments/add")
	public String assignmentsAdd(@RequestParam("id") String id, Model model, HttpSession session) {
		 LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		 AssignmentsModel assign = assignService.getByAssignmentId(id);
		 MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		 if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
				throw new ResourceNotFoundException("Assignment");
			}
		 if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are not a teacher, you can't add an Assignment.");
		 }
		 
		 if(assign.getIsAdded()) {
			 throw new NotAllowedException("You can't add an Assignment that is already added.");
		 }
		 
		 List<MembershipsModel> members = memberService.getByClassroomId(assign.getClassroomId());
		 for(MembershipsModel memberModel : members) {
			 if(memberModel.getRole().equals(MembershipRole.STUDENT)) {
				 if(submissionService.getSpecificSubmissions(assign.getAssignmentId(), memberModel.getMembershipId()) == null) {
				 submissionService.saveSubmission(submissionService.autoGenSubmission(assign.getAssignmentId(), memberModel.getMembershipId(), member.getMembershipId()));
				 }
			 }
		 }
		 
		 assign.setIsOpen(false);
		 assign.setAddedAt(LocalDateTime.now());
		 assign.setIsAdded(true);
		 assignService.updateAssignment(assign);
		 return "redirect:/assignments/teacher?id=" + assign.getAssignmentId();
		 
	}
	
	@GetMapping("/assignments/unadd")
	public String assignmentsUnadd(@RequestParam("id") String id, Model model, HttpSession session) {
		 LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		 AssignmentsModel assign = assignService.getByAssignmentId(id);
		 MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		 if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
				throw new ResourceNotFoundException("Assignment");
		 }
		 if(member.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are not a teacher, you can't unadd an Assignment.");
		 }
		 
		 if(!assign.getIsAdded()) {
			 throw new NotAllowedException("You can't unadd an Assignment that is not added yet.");
		 }
		 
		 List<MembershipsModel> members = memberService.getByClassroomId(assign.getClassroomId());
		 for(MembershipsModel memberModel : members) {
			 SubmissionsModel specificSubmission = submissionService.getSpecificSubmissions(assign.getAssignmentId(), memberModel.getMembershipId());
			 if(specificSubmission != null) {
				 if(specificSubmission.getStatus().equals(SubmissionStatus.AUTOSUBMITTED)) {
					submissionService.permDeleteSubmission(specificSubmission);
				 }
			 }
		 }
		 
		 assign.setIsOpen(true);
		 assign.setAddedAt(null);
		 assign.setIsAdded(false);
		 assignService.updateAssignment(assign);
		 return "redirect:/assignments/teacher?id=" + assign.getAssignmentId();
		 
	}
	
	@PostMapping("/assignments/comments")
	public String assignmentsComments(@RequestParam("assignmentId") String id, @RequestParam("content") String content, @RequestParam("isPrivate") Boolean isPrivate, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel anounce = assignService.getByAssignmentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), anounce.getClassroomId());
		
		CommentsModel comment = new CommentsModel();
		comment.setAssignmentId(id);
		comment.setContent(content);
		comment.setIsPrivate(isPrivate);
		comment.setMembershipId(member.getMembershipId());
		
		commentService.saveComment(comment);
		return "redirect:/assignments?id=" + id;
	}
	
	@PostMapping("/assignments/comments/edit")
	public String assignmentsCommentsEdit(@RequestParam("commentId") String id, @RequestParam("content") String content, @RequestParam("isPrivate") Boolean isPrivate, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		CommentsModel comment = commentService.getByCommentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assignService.getByAssignmentId(comment.getAssignmentId()).getClassroomId());
		
		if(!comment.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't edit that Comment.");
		}
		
		comment.setContent(content);
		comment.setIsPrivate(isPrivate);
		comment.setEditedAt(LocalDateTime.now());
		comment.setMembershipId(member.getMembershipId());
		
		commentService.updateComment(comment);
		return "redirect:/assignments?id=" + id;
	}
	
	@PostMapping("/assignments/comments/delete")
	public String assignmentsCommentsDelete(@RequestParam("commentId") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		CommentsModel comment = commentService.getByCommentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assignService.getByAssignmentId(comment.getAssignmentId()).getClassroomId());
		
		if(!comment.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't delete that Comment.");
		}
		
		commentService.permDeleteComment(comment);
		return "redirect:/assignments?id=" + comment.getAssignmentId();
	}
	
	@GetMapping("/assignments/todo")
	public String assignmentsTodo(Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		List<MembershipsModel> memberships = memberService.getByUserId(login.getUserId());
		List<AssignmentsModel> todo = new ArrayList<AssignmentsModel>();
		
		
		for (MembershipsModel member : memberships) {

		    if (!member.getRole().equals(MembershipRole.STUDENT)) {
		        continue;
		    }

		    if (classService.getArchivedByClassroomId(member.getClassroomId()) != null) {
		        continue;
		    }

		    List<AssignmentsModel> assignments =
		            assignService.getByClassroomId(member.getClassroomId());

		    for (AssignmentsModel assign : assignments) {

		        if (submissionService.getSpecificSubmissions(
		                assign.getAssignmentId(),
		                member.getMembershipId()) == null) {

		            todo.add(assign);
		        }
		    }
		}
		
		model.addAttribute("assignments", todo);
		model.addAttribute("contentPage", "assignments/todo.jsp");
		return "layout";
	}
	
	@GetMapping("/assignments/toreview")
	public String assignmentsToreview(Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		List<MembershipsModel> memberships = memberService.getByUserId(login.getUserId());
		List<AssignmentsModel> toreview = new ArrayList<AssignmentsModel>();
		
		for (MembershipsModel member : memberships) {

		    if (member.getRole().equals(MembershipRole.STUDENT)) {
		        continue;
		    }

		    if (classService.getArchivedByClassroomId(member.getClassroomId()) != null) {
		        continue;
		    }

		    List<AssignmentsModel> assignments =
		            assignService.getByClassroomId(member.getClassroomId());

		    for (AssignmentsModel assign : assignments) {
		        if (!assign.getIsAdded()) {
		            toreview.add(assign);
		        }
		    }
		}
		
		model.addAttribute("assignments", toreview);
		model.addAttribute("contentPage", "assignments/toreview.jsp");
		return "layout";
		 
	}
	
	@GetMapping("/assignments/calender")
	public String assignmentsCalendar(Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		List<MembershipsModel> memberships = memberService.getByUserId(login.getUserId());
		List<AssignmentsModel> assignments1 = new ArrayList<AssignmentsModel>();
		
		for (MembershipsModel member : memberships) {

		    if (classService.getArchivedByClassroomId(member.getClassroomId()) != null) {
		        continue;
		    }

		    if (member.getRole().equals(MembershipRole.STUDENT)) {

		        List<AssignmentsModel> assignments =
		                assignService.getByClassroomId(member.getClassroomId());

		        for (AssignmentsModel assign : assignments) {
		            assignments1.add(assign);
		        }
		    }
		}
		
		List<AssignmentsModel> assignments2 = new ArrayList<AssignmentsModel>();
		
		for (MembershipsModel member : memberships) {

		    if (member.getRole().equals(MembershipRole.STUDENT)) {
		        continue;
		    }

		    if (classService.getArchivedByClassroomId(member.getClassroomId()) != null) {
		        continue;
		    }

		    List<AssignmentsModel> assignments =
		            assignService.getByClassroomId(member.getClassroomId());

		    for (AssignmentsModel assign : assignments) {
		        assignments2.add(assign);
		    }
		}
		
		model.addAttribute("assignmentsStudent", assignments1);
		model.addAttribute("assignmentsTeacher", assignments2);
		model.addAttribute("contentPage", "assignments/calendar.jsp");
		return "layout";
	}

}
