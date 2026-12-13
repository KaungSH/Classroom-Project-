package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Attachments;
import com.classroom.ksh.repository.interfaces.AttachmentsRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class AttachmentsRepository implements AttachmentsRepositoryInterface{
	
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Override
	public String saveAttachment(Attachments attachment) {
		return (String) getSession().save(attachment);
	}

	@Override
	public Attachments getByAttachmentId(String attachmentId) {
		return getSession().get(Attachments.class, attachmentId);
	}

	@Override
	public List<Attachments> getByAnnouncementId(String announcementId) {
	    return getSession().createQuery("select distinct att from Attachments att left join fetch att.announcement left join fetch att.submission left join fetch att.assignment where att.announcement.announcementId = :announcementId", Attachments.class).setParameter("announcementId", announcementId).getResultList();
	}

	@Override
	public List<Attachments> getByAssignmentId(String assignmentId) {
	    return getSession().createQuery("select distinct att from Attachments att left join fetch att.announcement left join fetch att.submission left join fetch att.assignment where att.assignment.assignmentId = :assignmentId", Attachments.class).setParameter("assignmentId", assignmentId).getResultList();
	}

	@Override
	public List<Attachments> getBySubmissionId(String submissionId) {
	    return getSession().createQuery("select distinct att from Attachments att left join fetch att.announcement left join fetch att.submission left join fetch att.assignment where att.submission.submissionId = :submissionId", Attachments.class).setParameter("submissionId", submissionId).getResultList();
	}

	@Override
	public String permDeleteAttachment(Attachments attachment) {
		getSession().remove(attachment);
		return attachment.getAttachmentId();
	}
	
	

}