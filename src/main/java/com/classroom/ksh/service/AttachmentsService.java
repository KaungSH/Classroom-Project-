package com.classroom.ksh.service;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Attachments;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.repository.interfaces.AttachmentsRepositoryInterface;
import com.classroom.ksh.service.interfaces.AttachmentsServiceInterface;
import com.classroom.ksh.service.mappers.AttachmentsMapper;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class AttachmentsService implements AttachmentsServiceInterface {
	
	private final AttachmentsRepositoryInterface attRepo;
	private final AttachmentsMapper attMapper;

	@Override
	public String saveAttachment(AttachmentsModel attachment) {
		return attRepo.saveAttachment(attMapper.toEntity(attachment));
	}

	@Override
	public AttachmentsModel getByAttachmentId(String attachmentId) {
		Attachments entity = attRepo.getByAttachmentId(attachmentId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return attMapper.toModel(entity);
	}

	@Override
	public List<AttachmentsModel> getByAnnouncementId(String announcementId) {
		return attMapper.toModelList(attRepo.getByAnnouncementId(announcementId));
	}

	@Override
	public List<AttachmentsModel> getByAssignmentId(String assignmentId) {
		return attMapper.toModelList(attRepo.getByAssignmentId(assignmentId));
	}

	@Override
	public List<AttachmentsModel> getBySubmissionId(String submissionId) {
		return attMapper.toModelList(attRepo.getBySubmissionId(submissionId));
	}

	@Override
	public String permDeleteAttachment(AttachmentsModel attachment) {
		return attRepo.permDeleteAttachment(attMapper.toEntity(attachment));
	}

}
