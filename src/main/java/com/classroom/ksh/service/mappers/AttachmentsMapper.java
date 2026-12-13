package com.classroom.ksh.service.mappers;

import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Attachments;
import com.classroom.ksh.model.AttachmentsModel;
import com.classroom.ksh.repository.interfaces.AnnouncementsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.AssignmentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.SubmissionsRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class AttachmentsMapper {
	private final AssignmentsRepositoryInterface  assignRepo;
	private final AnnouncementsRepositoryInterface announceRepo;
	private final SubmissionsRepositoryInterface submRepo;
	
	public Attachments toEntity(AttachmentsModel model) {
	    if (model == null) {
	        return null;
	    }

	    Attachments entity = new Attachments();
	    entity.setAttachmentId(model.getAttachmentId());
	    entity.setFilepath(model.getFilepath());
	    entity.setFilename(model.getFilename());
	    entity.setUploadedAt(model.getUploadedAt());

	    if (model.getAnnouncementId() != null) {
	        entity.setAnnouncement(announceRepo.getByAnnouncementId(model.getAnnouncementId()));
	    }
	    if (model.getSubmissionId() != null) {
	        entity.setSubmission(submRepo.getBySubmissionId(model.getSubmissionId()));
	    }
	    if (model.getAssignmentId() != null) {
	        entity.setAssignment(assignRepo.getByAssignmentId(model.getAssignmentId()));
	    }

	    return entity;
	}

	public AttachmentsModel toModel(Attachments entity) {
	    if (entity == null) {
	        return null;
	    }

	    AttachmentsModel model = new AttachmentsModel();
	    model.setAttachmentId(entity.getAttachmentId());
	    model.setFilename(entity.getFilename());
	    model.setFilepath(entity.getFilepath());
	    model.setUploadedAt(entity.getUploadedAt());

	    if (entity.getAnnouncement() != null) {
	        model.setAnnouncementId(entity.getAnnouncement().getAnnouncementId());
	    }
	    if (entity.getSubmission() != null) {
	        model.setSubmissionId(entity.getSubmission().getSubmissionId());
	    }
	    if (entity.getAssignment() != null) {
	        model.setAssignmentId(entity.getAssignment().getAssignmentId());
	    }

	    return model;
	}
	
	public List<Attachments> toEntityList(List<AttachmentsModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<AttachmentsModel> toModelList(List<Attachments> entities) {
		return entities.stream().map(this::toModel).toList();
	}

}
