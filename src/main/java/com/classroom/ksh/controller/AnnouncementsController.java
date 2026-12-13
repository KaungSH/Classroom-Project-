package com.classroom.ksh.controller;

import java.time.LocalDateTime;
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
import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.model.CommentsModel;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.service.interfaces.AnnouncementsServiceInterface;
import com.classroom.ksh.service.interfaces.AttachmentsServiceInterface;
import com.classroom.ksh.service.interfaces.ClassroomsServiceInterface;
import com.classroom.ksh.service.interfaces.CommentsServiceInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.utils.SaveFileUtil;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class AnnouncementsController {
	
	private final AnnouncementsServiceInterface announceService;
	private final MembershipsServiceInterface memberService;
	private final AttachmentsServiceInterface attachService;
	private final SaveFileUtil saveFileUtil;
	private final CommentsServiceInterface commentService;
	private final ClassroomsServiceInterface classService;
	
	@GetMapping("/announcements/create")
	public String announcementsCreate(@RequestParam("classroomId") String classroomId, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		
		//Carry this field as hidden
		model.addAttribute("classroomId", classroomId);
		
		model.addAttribute("announcement", new AnnouncementsModel());
		model.addAttribute("contentPage", "announcements/create.jsp");
		return "layout";
	}
	
	@PostMapping("/announcements/create")
	public String announcementsCreate(@ModelAttribute("announcement")@Validated AnnouncementsModel announcement, BindingResult bindingResult, @RequestParam("classroomId") String classroomId, @RequestParam(value = "attachments", required = false) List<Part> attachments, HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(bindingResult.hasErrors()) {
			model.addAttribute("classroomId", classroomId);
			model.addAttribute("announcement", announcement);
			model.addAttribute("contentPage", "announcements/create.jsp");
			return "layout";
		}
		
		String announcementId = UUID.randomUUID().toString();
		
		announcement.setAnnouncementId(announcementId);
		announcement.setMembershipId(member.getMembershipId());
		announceService.saveAnnouncement(announcement);
		
		if (attachments != null) {
	        for (Part attach : attachments) {
	            if (attach != null && attach.getSize() > 0) {
	            	AttachmentsModel attachment = new AttachmentsModel();
	            	attachment.setFilename(attach.getSubmittedFileName());
	            	attachment.setFilepath(saveFileUtil.saveFile(attach));
	            	attachment.setAnnouncementId(announcementId);
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		return "redirect:/classrooms?id=" + classroomId;
		
	}
	
	
	@GetMapping("/announcements/edit")
	public String announcementsEdit(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel anounce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), anounce.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		if(!anounce.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't edit that Announcement.");
		}
		
		model.addAttribute("attachments", attachService.getByAnnouncementId(id));
		model.addAttribute("announcement", anounce);
		model.addAttribute("contentPage", "announcements/edit.jsp");
		return "layout";
	}
	
	@PostMapping("/announcements/edit")
	public String announcementsEdit(@ModelAttribute("announcement")@Validated AnnouncementsModel announcement, BindingResult bindingResult, @RequestParam(value = "removedattachements", required = false) List<String> removedAttachmentIds, @RequestParam(value = "newattachments", required = false) List<Part> newAttachments, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announcement.getClassroomId());
		if(bindingResult.hasErrors()) {
			model.addAttribute("attachments", attachService.getByAnnouncementId(announcement.getAnnouncementId()));
			model.addAttribute("contentPage", "announcements/edit.jsp");
			return "layout";
		}
		
		int remainingAttachments = attachService.getByAnnouncementId(announcement.getAnnouncementId()).size() - (removedAttachmentIds == null ? 0 : removedAttachmentIds.size());
		int newAttachmentCount = 0;
		if (newAttachments != null) {
			for (Part attach : newAttachments) {
				if (attach != null && attach.getSize() > 0) {
					newAttachmentCount++;
				}
			}
		}
		
		if (remainingAttachments + newAttachmentCount > 10) {
			model.addAttribute("attachments", attachService.getByAnnouncementId(announcement.getAnnouncementId()));
			model.addAttribute("contentPage", "announcements/edit.jsp");
			return "layout";
		}
		
		announcement.setMembershipId(member.getMembershipId());
		announceService.updateAnnouncement(announcement);
		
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
	            	attachment.setAnnouncementId(announcement.getAnnouncementId());
	            	attachService.saveAttachment(attachment);
	            }
	        }
	    }
		return "redirect:/classrooms?id=" + announcement.getClassroomId();
		
	}
	
	@GetMapping("/announcements")
	public String announcements(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel announce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announce.getClassroomId());
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		
		model.addAttribute("attachments", attachService.getByAnnouncementId(id));
		model.addAttribute("comments", commentService.getListModelByAnnouncementId(id));
		
		model.addAttribute("currentMembershipId", member.getMembershipId());
		
		model.addAttribute("comments", commentService.getListModelByAnnouncementId(id));
	    model.addAttribute("privateComments", commentService.getListModelPrivateByAnnouncementId(id));
		
		model.addAttribute("announcement", announce);
		model.addAttribute("contentPage", "announcements/view.jsp");
		return "layout";
	}
	
	@GetMapping("/announcements/delete")
	public String announcementsDelete(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel announce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announce.getClassroomId());
		if(!member.getRole().equals(MembershipRole.OWNER) && !announce.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Delete that Announcement.");
		}
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		
		model.addAttribute("item", "Announcement");
		model.addAttribute("link", "announcements");
		model.addAttribute("classroomId", announce.getClassroomId());
		model.addAttribute("id", id);
		model.addAttribute("contentPage", "common/delete.jsp");
		return "layout";
	}
	
	@PostMapping("/announcements/delete")
	public String announcementsDelete(@RequestParam("id") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel announce = announceService.getByAnnouncementId(id);
		announce.setDeletedBy(memberService.getByUserIdAndClassroomId(login.getUserId(), announce.getClassroomId()).getMembershipId());
		announceService.deleteAnnouncement(announce);
		return "redirect:/classrooms?id=" + announce.getClassroomId();
	}
	
	@PostMapping("/announcements/permdelete")
	public String announcementsPermdelete(@RequestParam("id") String id, Model model, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel announce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announce.getClassroomId());
		if(!member.getRole().equals(MembershipRole.OWNER) && !announce.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Delete that Announcement.");
		}
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		
		announceService.permDeleteAnnouncement(announce);
		return "redirect:/trash";
	}
	
	@PostMapping("/announcements/recover")
	public String announcementsRecover(@RequestParam("id") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel announce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announce.getClassroomId());
		if(!member.getRole().equals(MembershipRole.OWNER) && !announce.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't Recover that Announcement.");
		}
		if(classService.getByClassroomId(member.getClassroomId()).getClassroomStatus().equals(ClassroomStatus.ARCHIVED)) {
			throw new ResourceNotFoundException("Announcement");
		}
		
		announceService.recoverAnnouncement(announce);
		return "redirect:/trash";
	}
	
	@PostMapping("/announcements/comments")
	public String announcementsComments(@RequestParam("announcementId") String id, @RequestParam("content") String content, @RequestParam("isPrivate") Boolean isPrivate, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		AnnouncementsModel anounce = announceService.getByAnnouncementId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), anounce.getClassroomId());
		
		CommentsModel comment = new CommentsModel();
		comment.setAnnouncementId(id);
		comment.setContent(content);
		comment.setIsPrivate(isPrivate);
		comment.setMembershipId(member.getMembershipId());
		
		commentService.saveComment(comment);
		return "redirect:/announcements?id=" + id;
	}
	
	@PostMapping("/announcements/comments/edit")
	public String announcementsCommentsEdit(@RequestParam("commentId") String id, @RequestParam("content") String content, @RequestParam("isPrivate") Boolean isPrivate, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		CommentsModel comment = commentService.getByCommentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announceService.getByAnnouncementId(comment.getAnnouncementId()).getClassroomId());
		
		if(!comment.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't edit that Comment.");
		}
		
		comment.setContent(content);
		comment.setIsPrivate(isPrivate);
		comment.setEditedAt(LocalDateTime.now());
		comment.setMembershipId(member.getMembershipId());
		
		commentService.updateComment(comment);
		return "redirect:/announcements?id=" + id;
	}
	
	@PostMapping("/announcements/comments/delete")
	public String announcementsCommentsDelete(@RequestParam("commentId") String id, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		CommentsModel comment = commentService.getByCommentId(id);
		MembershipsModel member = memberService.getByUserIdAndClassroomId(login.getUserId(), announceService.getByAnnouncementId(comment.getAnnouncementId()).getClassroomId());
		
		if(!comment.getMembershipId().equals(member.getMembershipId())) {
			throw new NotAllowedException("You can't delete that Comment.");
		}
		
		commentService.permDeleteComment(comment);
		return "redirect:/announcements?id=" + comment.getAnnouncementId();
	}
	
}
