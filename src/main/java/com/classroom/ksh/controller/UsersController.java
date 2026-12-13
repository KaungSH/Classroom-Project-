package com.classroom.ksh.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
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

import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.model.UsersSettingsModel;
import com.classroom.ksh.service.interfaces.AnnouncementsServiceInterface;
import com.classroom.ksh.service.interfaces.AssignmentsServiceInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.interfaces.UsersServiceInterface;
import com.classroom.ksh.service.utils.SaveImgUtil;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class UsersController {

	private final UsersServiceInterface userService;
	private final SaveImgUtil saveImgUtil;
	private final MembershipsServiceInterface memberService;
	private final AnnouncementsServiceInterface announceService;
	private final AssignmentsServiceInterface assignService;
	
	@GetMapping("users/settings")
	public String editUser(HttpSession session, Model model) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		model.addAttribute("settings", userService.getSettingsById(login.getUserId()));
		model.addAttribute("contentPage", "users/settings.jsp");
		return "layout";
	}
	
	@PostMapping("users/settings")
	public String editUser(@ModelAttribute("settings")@Validated UsersSettingsModel user, BindingResult bindingResult, @RequestParam(value = "coverImgPart", required = false) Part imgPart, @RequestParam(value = "backgroundPart", required = false) Part backgroundPart, @RequestParam(value = "removeBackground", required = false) Boolean removeBackground, HttpSession oldsession, HttpServletRequest request, Model model) {
		LoginModel login = (LoginModel) oldsession.getAttribute("loggedInUser");
		if(bindingResult.hasErrors()) {
			model.addAttribute("contentPage", "users/settings.jsp");
			return "layout";
		}
		
		String imgPath = saveImgUtil.saveImgFile(imgPart);
		if(imgPath != null) {
			user.setProfileImgPath(imgPath);
		}
		
		if (Boolean.TRUE.equals(removeBackground)) {
		    user.setBackgroundPath(null);
		} else if (backgroundPart != null && backgroundPart.getSize() > 0) {
		    user.setBackgroundPath(saveImgUtil.saveImgFile(backgroundPart));
		}
		
		userService.saveSettings(user);
		login.setUsername(user.getUsername());
		login.setBackgroundPath(user.getBackgroundPath());
		login.setIsLightmode(user.getIsLightmode());
		login.setProfileImgPath(user.getProfileImgPath());
		oldsession.invalidate();
		HttpSession session = request.getSession(true);
		session.setAttribute("loggedInUser", login);
		return "redirect:/users/settings";
	}
	
	@PostMapping("/users/suspend/do") 
	public String usersSuspendDo(@RequestParam(value = "classroomId") String classroomId, @RequestParam(value = "membershipId") String membershipId, HttpSession session){
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel suspender = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(suspender.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are a student in this Class, you can't suspend anyone.");
		}
		MembershipsModel member = memberService.getByMembershipId(membershipId);
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("This User is Banned.");
		}
		
		if(member.getStatus().equals(MembershipStatus.SUSPENDED)) {
			throw new NotAllowedException("This User is already Suspended.");
		}
		
		member.setStatus(MembershipStatus.SUSPENDED);
		memberService.changeStatus(member);
		return "redirect:/classrooms?id=" + classroomId;
	}
	
	@PostMapping("/users/suspend/undo") 
	public String usersSuspendUndo(@RequestParam(value = "classroomId") String classroomId, @RequestParam(value = "membershipId") String membershipId, HttpSession session){
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel suspender = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(suspender.getRole().equals(MembershipRole.STUDENT)) {
			throw new NotAllowedException("You are a student in this Class, you can't un-suspend anyone.");
		}
		MembershipsModel member = memberService.getByMembershipId(membershipId);
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("This User is Banned.");
		}
		
		if(member.getStatus().equals(MembershipStatus.NORMAL)) {
			throw new NotAllowedException("This User is not Suspended.");
		}
		member.setStatus(MembershipStatus.NORMAL);
		memberService.changeStatus(member);
		return "redirect:/classrooms?id=" + classroomId;
	}
	
	@PostMapping("/users/ban/do")
	public String usersBanDo(@RequestParam(value = "classroomId") String classroomId, @RequestParam(value = "membershipId") String membershipId, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel banner = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(!banner.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You are not the Owner of this Class, you can't ban anyone.");
		}
		
		MembershipsModel member = memberService.getByMembershipId(membershipId);
		if(member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("This User is already Banned.");
		}
		
		if(member.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("The Owner can't be Banned.");
		}
		
		List<AnnouncementsModel> announcements = announceService.getAllByMemAndClassId(membershipId);
		for(AnnouncementsModel announce : announcements) {
			announceService.deleteAnnouncement(announce);
		}
		
		if(!member.getRole().equals(MembershipRole.STUDENT)) {
			List<AssignmentsModel> assignments = assignService.getAllByMemAndClassId(membershipId);
			for(AssignmentsModel assign : assignments) {
				assignService.deleteAssignment(assign);
			}
		}
		
		member.setStatus(MembershipStatus.BANNED);
		memberService.changeStatus(member);
		return "redirect:/classrooms?id=" + classroomId;
	}
	
	@PostMapping("/users/ban/undo")
	public String usersBanUndo(@RequestParam(value = "classroomId") String classroomId, @RequestParam(value = "membershipId") String membershipId, HttpSession session) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		MembershipsModel banner = memberService.getByUserIdAndClassroomId(login.getUserId(), classroomId);
		if(!banner.getRole().equals(MembershipRole.OWNER)) {
			throw new NotAllowedException("You are not the Owner of this Class, you can't un-ban anyone.");
		}
		
		MembershipsModel member = memberService.getByMembershipId(membershipId);
		if(!member.getStatus().equals(MembershipStatus.BANNED)) {
			throw new NotAllowedException("This User is not Banned.");
		}
		
		List<AnnouncementsModel> announcements = announceService.getAllByMemAndClassId(membershipId);
		for(AnnouncementsModel announce : announcements) {
			announceService.recoverAnnouncement(announce);
		}
		
		if(!member.getRole().equals(MembershipRole.STUDENT)) {
			List<AssignmentsModel> assignments = assignService.getAllByMemAndClassId(membershipId);
			for(AssignmentsModel assign : assignments) {
				assignService.recoverAssignment(assign);
			}
		}
		
		member.setStatus(MembershipStatus.NORMAL);
		memberService.changeStatus(member);
		return "redirect:/classrooms?id=" + classroomId;
	}

}
