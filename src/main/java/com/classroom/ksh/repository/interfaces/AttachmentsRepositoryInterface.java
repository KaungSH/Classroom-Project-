package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Attachments;

public interface AttachmentsRepositoryInterface {
	public String saveAttachment(Attachments attachment);
	public Attachments getByAttachmentId(String attachmentId);
	public List<Attachments> getByAnnouncementId(String announcementId);
	public List<Attachments> getByAssignmentId(String assignmentId);
	public List<Attachments> getBySubmissionId(String submissionId);
	public String permDeleteAttachment(Attachments attachment);
}
