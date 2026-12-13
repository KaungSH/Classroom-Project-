package com.classroom.ksh.service.mappers;

import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Comments;
import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.CommentListModel;
import com.classroom.ksh.model.CommentsModel;
import com.classroom.ksh.repository.interfaces.AnnouncementsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.AssignmentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.CommentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class CommentsMapper {
	private final AnnouncementsRepositoryInterface announceRepo;
	private final AssignmentsRepositoryInterface assignRepo;
	private final CommentsRepositoryInterface commentRepo;
	private final MembershipsRepositoryInterface memberRepo;
	private final UsersRepositoryInterface userRepo;
	
	public Comments toEntity(CommentsModel model) {
	    if (model == null) {
	        return null;
	    }

	    Comments entity = new Comments();
	    entity.setCommentId(model.getCommentId());
	    entity.setContent(model.getContent());
	    entity.setCreatedAt(model.getCreatedAt());
	    entity.setEditedAt(model.getEditedAt());
	    entity.setIsPrivate(model.getIsPrivate());

	    if (model.getMembershipId() != null) {
	        entity.setMembership(memberRepo.getByMembershipId(model.getMembershipId()));
	    }
	    if (model.getAnnouncementId() != null) {
	        entity.setAnnouncement(announceRepo.getByAnnouncementId(model.getAnnouncementId()));
	    }
	    if (model.getAssignmentId() != null) {
	        entity.setAssignment(assignRepo.getByAssignmentId(model.getAssignmentId()));
	    }
	    if (model.getParentCommentId() != null) {
	        entity.setParentComment(commentRepo.getByCommentId(model.getParentCommentId()));
	    }

	    return entity;
	}

	public CommentsModel toModel(Comments entity) {
	    if (entity == null) {
	        return null;
	    }

	    CommentsModel model = new CommentsModel();
	    model.setCommentId(entity.getCommentId());
	    model.setContent(entity.getContent());
	    model.setCreatedAt(entity.getCreatedAt());
	    model.setEditedAt(entity.getEditedAt());
	    model.setIsPrivate(entity.getIsPrivate());

	    if (entity.getMembership() != null) {
	        model.setMembershipId(entity.getMembership().getMembershipId());
	    }
	    if (entity.getAnnouncement() != null) {
	        model.setAnnouncementId(entity.getAnnouncement().getAnnouncementId());
	    }
	    if (entity.getAssignment() != null) {
	        model.setAssignmentId(entity.getAssignment().getAssignmentId());
	    }
	    if (entity.getParentComment() != null) {
	        model.setParentCommentId(entity.getParentComment().getCommentId());
	    }

	    return model;
	}
	
	public CommentListModel toListModel(Comments entity) {
	    if (entity == null) {
	        return null;
	    }

	    CommentListModel model = new CommentListModel();
	    model.setCommentId(entity.getCommentId());
	    model.setContent(entity.getContent());
	    model.setCreatedAt(entity.getCreatedAt());
	    model.setEditedAt(entity.getEditedAt());
	    model.setIsPrivate(entity.getIsPrivate());

	    if (entity.getMembership() != null) {
	        model.setMembershipId(entity.getMembership().getMembershipId());
	    }
	    if (entity.getAnnouncement() != null) {
	        model.setAnnouncementId(entity.getAnnouncement().getAnnouncementId());
	    }
	    if (entity.getAssignment() != null) {
	        model.setAssignmentId(entity.getAssignment().getAssignmentId());
	    }
	    if (entity.getParentComment() != null) {
	        model.setParentCommentId(entity.getParentComment().getCommentId());
	    }
	    
	    Users user = userRepo.getByUserId(entity.getMembership().getUser().getUserId());
	    model.setUsername(user.getUsername());
	    model.setProfileImgPath(user.getProfileImgPath());
	    return model;
	}
	
	public List<Comments> toEntityList(List<CommentsModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<CommentsModel> toModelList(List<Comments> entities) {
		return entities.stream().map(this::toModel).toList();
	}
	
	public List<CommentListModel> toListModelList(List<Comments> entities) {
		return entities.stream().map(this::toListModel).toList();
	}

}
