
package com.classroom.ksh.controller;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.model.ClassroomsModel;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.service.RememberMeService;
import com.classroom.ksh.service.interfaces.AnnouncementsServiceInterface;
import com.classroom.ksh.service.interfaces.AssignmentsServiceInterface;
import com.classroom.ksh.service.interfaces.AttachmentsServiceInterface;
import com.classroom.ksh.service.interfaces.ClassroomsServiceInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.interfaces.SubmissionsServiceInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class StarterController {

    private final MembershipsServiceInterface membershipService;
    private final ClassroomsServiceInterface classService;
    private final AssignmentsServiceInterface assignService;
    private final RememberMeService rememberMeService;
    private final AttachmentsServiceInterface attachService;
    private final AnnouncementsServiceInterface announceService;
    private final SubmissionsServiceInterface submissionService;

    @GetMapping("/")
    public String showIndex(HttpServletRequest request, HttpServletResponse response) {
        HttpSession session = request.getSession(false);
        LoginModel loginModel = null;
        if (session != null) {
            loginModel = (LoginModel) session.getAttribute("loggedInUser");
        }
        // No active session login? Try Remember Me authentication.
        if (loginModel == null) {
            loginModel = rememberMeService.autoLogin(request, response);
            if (loginModel != null) {
                session = request.getSession(true);
                session.setAttribute("loggedInUser", loginModel);
            }
        }

        if (loginModel != null) {
            return "redirect:/home";
        }

        return "index";
    }

    @GetMapping("/home")
    public String showHome(HttpSession session, Model model) {
        LoginModel loginModel = (LoginModel) session.getAttribute("loggedInUser");
        if (loginModel == null) {
            return "redirect:/";
        }
        List<ClassroomsModel> enrolled = new ArrayList<>();
        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.STUDENT)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
        	enrolled.add(classroom);
        }

        List<ClassroomsModel> teaching = new ArrayList<>();

        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.TEACHER)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
            teaching.add(classroom);
        }

        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.OWNER)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
            if(classroom == null) {continue;}
            teaching.add(classroom);
        }

        List<AssignmentsModel> due = new ArrayList<>();

        for (ClassroomsModel klass : enrolled) {
            due.addAll(assignService.getDueByClassroomId(klass.getClassroomId()));
        }

        for (ClassroomsModel klass : teaching) {
            due.addAll(assignService.getDueByClassroomId(klass.getClassroomId()));
        }

        model.addAttribute("enrolled", enrolled);
        model.addAttribute("teaching", teaching);
        model.addAttribute("due", due);
        model.addAttribute("contentPage", "home.jsp");

        return "layout";
    }
    
    @GetMapping("/trash")
    public String showTrash(HttpSession session, Model model) {
        LoginModel loginModel = (LoginModel) session.getAttribute("loggedInUser");
        if (loginModel == null) {
            return "redirect:/";
        }
        
        List<AssignmentsModel> assigns = new ArrayList<AssignmentsModel>();
        List<AnnouncementsModel> announces = new ArrayList<AnnouncementsModel>();
        
        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.TEACHER)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
        	assigns.addAll(assignService.getDeletedByMemAndClassId(member.getMembershipId()));
        	announces.addAll(announceService.getDeletedByMemAndClassId(member.getMembershipId()));
        }

        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.STUDENT)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
        	if(classroom == null) {continue;}
        	announces.addAll(announceService.getDeletedByMemAndClassId(member.getMembershipId()));
        }

        for (MembershipsModel member : membershipService.getByMembershipRole(loginModel.getUserId(), MembershipRole.OWNER)) {
        	ClassroomsModel classroom = classService.getByClassroomIdForList(member.getClassroomId());
            if(classroom == null) {continue;}
            assigns.addAll(assignService.getDeletedByMemAndClassId(member.getMembershipId()));
        	announces.addAll(announceService.getDeletedByMemAndClassId(member.getMembershipId()));
        }
        
        for (AssignmentsModel assign : assigns) {
            if (assign.getDeletedAt().isBefore(LocalDateTime.now().minusDays(30))) {
                assignService.permDeleteAssignment(assign);
            }
        }
        
        for (AnnouncementsModel announce : announces) {
            if (announce.getDeletedAt().isBefore(LocalDateTime.now().minusDays(30))) {
            	announceService.permDeleteAnnouncement(announce);
            }
        }

        model.addAttribute("assignments", assigns);
        model.addAttribute("announcements", announces);
        model.addAttribute("contentPage", "trash.jsp");

        return "layout";
    }
    
    @GetMapping("/files/download")
    public void downloadFile(@RequestParam("attachmentId") String attachmentId, HttpSession session, HttpServletResponse response) throws IOException {

        LoginModel loginModel = (LoginModel) session.getAttribute("loggedInUser");

        AttachmentsModel attachment = attachService.getByAttachmentId(attachmentId);

        String classroomId = null;

        if (attachment.getAnnouncementId() != null) {
        	AnnouncementsModel announce = announceService.getByAnnouncementId(attachment.getAnnouncementId());
        	if(announce.getIsDeleted() == true) {
        		throw new ResourceNotFoundException("Attachment");
        	}
            classroomId = announce.getClassroomId();
            
        } else if (attachment.getAssignmentId() != null) {
        	AssignmentsModel assign = assignService.getByAssignmentId(attachment.getAssignmentId());
        	if(assign.getIsDeleted() == true) {
        		throw new ResourceNotFoundException("Attachment");
        	}
            classroomId = assign.getClassroomId();
            
        } else if (attachment.getSubmissionId() != null) {
            String assignmentId = submissionService.getBySubmissionId(attachment.getSubmissionId()).getAssignmentId();
            AssignmentsModel assign = assignService.getByAssignmentId(assignmentId);
            if(assign.getIsDeleted() == true) {
            	throw new ResourceNotFoundException("Attachment");
            }
            classroomId = assign.getClassroomId();

        } else {
            throw new ResourceNotFoundException("Attachment");
        }

        // Retrieve the classroom, including archived classrooms.
        ClassroomsModel klass = classService.getByClassroomIdUnchecked(classroomId);

        if (klass == null) {
            klass = classService.getArchivedByClassroomId(classroomId);
        }

        if (klass == null) {
            throw new ResourceNotFoundException("Classroom");
        }

        // Verify that the logged-in user belongs to this classroom.
        MembershipsModel member =
            membershipService.getByUserIdAndClassroomId(
                loginModel.getUserId(),
                klass.getClassroomId()
            );

        // Students cannot download submission attachments.
        if (attachment.getSubmissionId() != null
                && member.getRole().equals(MembershipRole.STUDENT)) {
            throw new NotAllowedException("You can't download that file.");
        }

        // Resolve the physical file path.
        String userHome = System.getProperty("user.home");

        Path uploadDir = Paths.get(
            userHome,
            "Downloads",
            "classroom_uploads_attachments"
        ).toAbsolutePath().normalize();

        Path filePath = uploadDir
            .resolve(attachment.getFilepath())
            .normalize();

        if (!filePath.startsWith(uploadDir)
                || !Files.isRegularFile(filePath)) {
            throw new ResourceNotFoundException("File");
        }

        // Set response content type.
        String contentType = Files.probeContentType(filePath);

        if (contentType == null) {
            contentType = "application/octet-stream";
        }

        response.setContentType(contentType);

        // Set download filename.
        String encodedFileName = URLEncoder.encode(
            attachment.getFilename(),
            StandardCharsets.UTF_8.name()
        ).replace("+", "%20");

        response.setHeader(
            "Content-Disposition",
            "attachment; filename*=UTF-8''" + encodedFileName
        );

        response.setContentLengthLong(Files.size(filePath));

        Files.copy(filePath, response.getOutputStream());
        response.flushBuffer();
    }
}
