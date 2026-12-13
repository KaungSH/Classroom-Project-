package com.classroom.ksh.service;

import java.util.ArrayList;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Comments;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.CommentListModel;
import com.classroom.ksh.model.CommentsModel;
import com.classroom.ksh.repository.interfaces.CommentsRepositoryInterface;
import com.classroom.ksh.service.interfaces.CommentsServiceInterface;
import com.classroom.ksh.service.mappers.CommentsMapper;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class CommentsService implements CommentsServiceInterface {
	
	private final CommentsRepositoryInterface commentRepo;
	private final CommentsMapper commentMapper;

	@Override
	public String saveComment(CommentsModel comment) {
		return commentRepo.saveComment(commentMapper.toEntity(comment));
	}

	@Override
	public List<CommentsModel> getAllComments() {
		return commentMapper.toModelList(commentRepo.getAllComments());
	}

	@Override
	public String updateComment(CommentsModel comment) {
		return commentRepo.updateComment(commentMapper.toEntity(comment));
	}

	@Override
	public CommentsModel getByCommentId(String commentId) {
		Comments entity = commentRepo.getByCommentId(commentId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return commentMapper.toModel(entity);
	}

	@Override
	public String changePrivate(CommentsModel comment) {
		return commentRepo.changePrivate(commentMapper.toEntity(comment));
	}

	@Override
	public List<CommentsModel> getAllByParentCommentId(String parentCommentId) {
		List<CommentsModel> models = new ArrayList<CommentsModel>();
		models.addAll(commentMapper.toModelList(commentRepo.getByParentCommentId(parentCommentId)));
		models.addAll(commentMapper.toModelList(commentRepo.getPrivateByParentCommentId(parentCommentId)));
		return models;
	}

	@Override
	public List<CommentsModel> getAllByAnnouncementId(String announcementId) {
		List<CommentsModel> models = new ArrayList<CommentsModel>();
		models.addAll(commentMapper.toModelList(commentRepo.getByAnnouncementId(announcementId)));
		models.addAll(commentMapper.toModelList(commentRepo.getPrivateByAnnouncementId(announcementId)));
		return models;
	}

	@Override
	public List<CommentsModel> getAllByAssignmentId(String assignmentId) {
		List<CommentsModel> models = new ArrayList<CommentsModel>();
		models.addAll(commentMapper.toModelList(commentRepo.getByAssignmentId(assignmentId)));
		models.addAll(commentMapper.toModelList(commentRepo.getPrivateByAssignmentId(assignmentId)));
		return models;
	}

	@Override
	public List<CommentsModel> getByParentCommentId(String parentCommentId) {
		return commentMapper.toModelList(commentRepo.getByParentCommentId(parentCommentId));
	}

	@Override
	public List<CommentsModel> getByAnnouncementId(String announcementId) {
		return commentMapper.toModelList(commentRepo.getByAnnouncementId(announcementId));
	}

	@Override
	public List<CommentsModel> getByAssignmentId(String assignmentId) {
		return commentMapper.toModelList(commentRepo.getByAssignmentId(assignmentId));
	}

	@Override
	public List<CommentsModel> getPrivateByParentCommentId(String parentCommentId) {
		return commentMapper.toModelList(commentRepo.getPrivateByParentCommentId(parentCommentId));
	}

	@Override
	public List<CommentsModel> getPrivateByAnnouncementId(String announcementId) {
		return commentMapper.toModelList(commentRepo.getPrivateByAnnouncementId(announcementId));
	}

	@Override
	public List<CommentsModel> getPrivateByAssignmentId(String assignmentId) {
		return commentMapper.toModelList(commentRepo.getPrivateByAssignmentId(assignmentId));
	}

	@Override
	public String permDeleteComment(CommentsModel comment) {
		return commentRepo.permDeleteComment(commentMapper.toEntity(comment));
	}

	@Override
	public List<CommentListModel> getListModelByParentCommentId(String parentCommentId) {
		return commentMapper.toListModelList(commentRepo.getByParentCommentId(parentCommentId));
	}

	@Override
	public List<CommentListModel> getListModelByAnnouncementId(String announcementId) {
		return commentMapper.toListModelList(commentRepo.getByAnnouncementId(announcementId));
	}

	@Override
	public List<CommentListModel> getListModelByAssignmentId(String assignmentId) {
		return commentMapper.toListModelList(commentRepo.getByAssignmentId(assignmentId));
	}

	@Override
	public List<CommentListModel> getListModelPrivateByParentCommentId(String parentCommentId) {
		return commentMapper.toListModelList(commentRepo.getPrivateByParentCommentId(parentCommentId));
	}

	@Override
	public List<CommentListModel> getListModelPrivateByAnnouncementId(String announcementId) {
		return commentMapper.toListModelList(commentRepo.getPrivateByAnnouncementId(announcementId));
	}

	@Override
	public List<CommentListModel> getListModelPrivateByAssignmentId(String assignmentId) {
		return commentMapper.toListModelList(commentRepo.getPrivateByAssignmentId(assignmentId));
	}

}
