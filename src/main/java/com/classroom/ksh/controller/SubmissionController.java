package com.classroom.ksh.controller;

import java.math.BigDecimal;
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
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.model.AttachmentsModel;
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
public class SubmissionController {
	
	private final AssignmentsServiceInterface assignService;
	private final AttachmentsServiceInterface attachService;
	private final SubmissionsServiceInterface submissionService;
	private final MembershipsServiceInterface memberService;
	private final SaveFileUtil saveFileUtil;
	private final CommentsServiceInterface commentService;
	private final ClassroomsServiceInterface classService;
	
	@PostMapping("/submission/create")
	public String submissionCreate(@ModelAttribute("submission")@Validated SubmissionsModel submission, BindingResult bindingResult, @RequestParam(value = "submissionAttachments", required = false)List<Part> submissionAttachments, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(bindingResult.hasErrors()) {
			model.addAttribute("attachments", attachService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("comments", commentService.getListModelByAssignmentId(assign.getAssignmentId()));
			
			model.addAttribute("privateComments", commentService.getListModelPrivateByAssignmentId(assign.getAssignmentId()));
		    model.addAttribute("subAttachments", attachService.getBySubmissionId(submission.getSubmissionId()));
		    model.addAttribute("currentMembershipId", member.getMembershipId());
			
			model.addAttribute("submission", submissionService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("assignment", assign);
			model.addAttribute("contentPage", "assignments/view-student.jsp");
			return "layout";
		}
		
		String submissionId = UUID.randomUUID().toString();
		
		submission.setSubmissionId(submissionId);
		submission.setMembershipId(member.getMembershipId());
		submission.setMarks(BigDecimal.ZERO);
		submissionService.saveSubmission(submission);
		
		if (submissionAttachments != null) {
	        for (Part attach : submissionAttachments) {
	            if (attach != null && attach.getSize() > 0) {
	            	AttachmentsModel attachment = new AttachmentsModel();
	            	attachment.setFilename(attach.getSubmittedFileName());
	            	attachment.setFilepath(saveFileUtil.saveFile(attach));
	            	attachment.setSubmissionId(submissionId);
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		
		return "redirect:/assignments?id=" + assign.getAssignmentId();
		
	}
	
	@GetMapping("/submissions/edit")
	public String submissionEdit(@RequestParam("id") String submissionId, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		SubmissionsModel submission = submissionService.getBySubmissionId(submissionId);
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Submission");
		}
		
		if (member.getRole().equals(MembershipRole.TEACHER) || member.getRole().equals(MembershipRole.OWNER)) {
	        return "redirect:/assignments/teacher?id=" + assign.getAssignmentId();
	    }
		if(submission.getStatus().equals(SubmissionStatus.HISTORY)) {
			submission = submissionService.getSpecificSubmissions(assign.getAssignmentId(), member.getMembershipId());
		}
	    
		model.addAttribute("attachments", attachService.getByAssignmentId(assign.getAssignmentId()));
	    model.addAttribute("comments", commentService.getListModelByAssignmentId(assign.getAssignmentId()));
	    model.addAttribute("privateComments", commentService.getListModelPrivateByAssignmentId(assign.getAssignmentId()));

	    model.addAttribute("currentMembershipId", member.getMembershipId());

	    model.addAttribute("submission", submission);
	    model.addAttribute("subAttachments", attachService.getBySubmissionId(submissionId));
	    model.addAttribute("assignment", assign);
	    model.addAttribute("contentPage", "assignments/view-student-edit.jsp");
	    return "layout";
	}
	
	
	@PostMapping("/submissions/edit") 
	public String submissionEdit(@ModelAttribute("submission")@Validated SubmissionsModel submission, BindingResult bindingResult, @RequestParam(value = "removedattachements", required = false) List<String> removedAttachmentIds, @RequestParam(value = "newattachments", required = false) List<Part> newAttachments, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(bindingResult.hasErrors()) {
			model.addAttribute("attachments", attachService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("comments", commentService.getListModelByAssignmentId(assign.getAssignmentId()));
			
			model.addAttribute("privateComments", commentService.getListModelPrivateByAssignmentId(assign.getAssignmentId()));

		    model.addAttribute("currentMembershipId", member.getMembershipId());
			
			model.addAttribute("submission", submissionService.getByAssignmentId(assign.getAssignmentId()));
			model.addAttribute("assignment", assign);
			model.addAttribute("contentPage", "assignments/view-student-edit.jsp");
			return "layout";
		}
		
		List<AttachmentsModel> originalAttachments = attachService.getBySubmissionId(submission.getSubmissionId());
		
		int remainingAttachments = originalAttachments.size() - (removedAttachmentIds == null ? 0 : removedAttachmentIds.size());
		int newAttachmentCount = 0;
		if (newAttachments != null) {
			for (Part attach : newAttachments) {
				if (attach != null && attach.getSize() > 0) {
					newAttachmentCount++;
				}
			}
		}
		
		if (remainingAttachments + newAttachmentCount > 10) {
			model.addAttribute("subAttachments", attachService.getBySubmissionId(submission.getSubmissionId()));
			model.addAttribute("contentPage", "assignments/view-student-edit.jsp");
			return "layout";
		}
		
		submissionService.historySubmission(submission);
		
		SubmissionsModel newSubmission = new SubmissionsModel();
		newSubmission.setSubmissionId(UUID.randomUUID().toString());
		newSubmission.setTitle(submission.getTitle());
		newSubmission.setContent(submission.getContent());
		newSubmission.setAssignmentId(submission.getAssignmentId());
		newSubmission.setMembershipId(member.getMembershipId());
		newSubmission.setStatus(submission.getStatus());
		
		submissionService.saveSubmission(newSubmission);
		
		if(newAttachments != null) {
	        for(Part attach : newAttachments) {
	            if(attach != null && attach.getSize() > 0) {
	            	AttachmentsModel attachment = new AttachmentsModel();
	            	attachment.setFilename(attach.getSubmittedFileName());
	            	attachment.setFilepath(saveFileUtil.saveFile(attach));
	            	attachment.setSubmissionId(newSubmission.getSubmissionId());
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		
		if(originalAttachments.size() > 0) {
			for(AttachmentsModel attach : originalAttachments) {
				if(removedAttachmentIds != null) {
					if(!removedAttachmentIds.contains(attach.getAttachmentId())) {
					AttachmentsModel newAttach = new AttachmentsModel();
					newAttach.setFilename(attach.getFilename());
					newAttach.setFilepath(attach.getFilepath());
					newAttach.setUploadedAt(attach.getUploadedAt());
					newAttach.setSubmissionId(newSubmission.getSubmissionId());
					attachService.saveAttachment(newAttach);
				}
				}
			}
		}
		
		
		return "redirect:/assignments?id=" + assign.getAssignmentId();
	}
	
	
	@GetMapping("/submissions/teacher")
	public String submissionsTeacher(@RequestParam("id") String submissionId, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		SubmissionsModel submission = submissionService.getBySubmissionId(submissionId);
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Submission");
		}
		
		if (member.getRole().equals(MembershipRole.STUDENT)) {
	        return "redirect:/assignments?id=" + assign.getAssignmentId();
	    }
		
		if(submission.getStatus().equals(SubmissionStatus.HISTORY)) {
			submission = submissionService.getSpecificSubmissions(assign.getAssignmentId(), submission.getMembershipId());
		}
		
		model.addAttribute("submission", submission);
	    model.addAttribute("attachments", attachService.getBySubmissionId(submissionId));
	    model.addAttribute("contentPage", "assignments/submission-grade.jsp");
	    return "layout";
	}
	
	@PostMapping("/submissions/teacher")
	public String submissionsTeacher(@ModelAttribute("submission") SubmissionsModel submission, Model model, HttpSession session) {
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		if(submission.getMarks() == null) {
			model.addAttribute("marksError", "Please submit a Mark.");
			model.addAttribute("submission", submission);
		    model.addAttribute("attachments", attachService.getBySubmissionId(submission.getSubmissionId()));
		    model.addAttribute("contentPage", "assignments/submission-grade.jsp");
		    return "layout";
		}
		
		if(submission.getMarks().compareTo(BigDecimal.ZERO) < 0 || submission.getMarks().compareTo(assign.getMaxScore()) > -1) {
			model.addAttribute("marksError", "Please submit a valid Mark.");
			model.addAttribute("submission", submission);
		    model.addAttribute("attachments", attachService.getBySubmissionId(submission.getSubmissionId()));
		    model.addAttribute("contentPage", "assignments/submission-grade.jsp");
		    return "layout";
		}
		
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		
		submission.setGradedBy(member.getMembershipId());
		submissionService.gradeSubmission(submission);
		return "redirect:/submissions/teacher?id=" + submission.getSubmissionId();
	}
	
	@GetMapping("/submissions/history")
	public String submissionsHistory(@RequestParam("id") String submissionId, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		SubmissionsModel submission = submissionService.getBySubmissionId(submissionId);
		AssignmentsModel assign = assignService.getByAssignmentId(submission.getAssignmentId());
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), assign.getClassroomId());
		
		if (member.getRole().equals(MembershipRole.STUDENT)) {
	        return "redirect:/assignments?id=" + assign.getAssignmentId();
	    }
		
		List<SubmissionsModel> submissionHistory = new ArrayList<SubmissionsModel>();
		submissionHistory.addAll(submissionService.getHistoryByAssignmentId(assign.getAssignmentId()));
		submissionHistory.add(submissionService.getSpecificSubmissions(assign.getAssignmentId(), submission.getMembershipId()));
		List<AttachmentsModel> attachHistory = new ArrayList<AttachmentsModel>();
		for(SubmissionsModel sub : submissionHistory) {
			attachHistory.addAll(attachService.getBySubmissionId(sub.getSubmissionId()));
		}
		
		System.out.println(submissionHistory.toString());
		System.out.println(assign.toString());
		System.out.println(attachHistory.toString());
		
		model.addAttribute("submissions", submissionHistory);
		model.addAttribute("assignment", assign);
		model.addAttribute("attachments", attachHistory);
		model.addAttribute("contentPage", "assignments/submission-history.jsp");
		return "layout";
	}
	

}
