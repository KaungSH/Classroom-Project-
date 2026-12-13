package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.model.AttachmentsModel;

public interface AttachmentsServiceInterface {
	public String saveAttachment(AttachmentsModel attachment);
	public AttachmentsModel getByAttachmentId(String attachmentId);
	public List<AttachmentsModel> getByAnnouncementId(String announcementId);
	public List<AttachmentsModel> getByAssignmentId(String assignmentId);
	public List<AttachmentsModel> getBySubmissionId(String submissionId);
	public String permDeleteAttachment(AttachmentsModel attachment);

}
