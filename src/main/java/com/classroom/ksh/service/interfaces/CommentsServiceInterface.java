package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.model.CommentListModel;
import com.classroom.ksh.model.CommentsModel;

public interface CommentsServiceInterface {
	public String saveComment(CommentsModel comment);
	public List<CommentsModel> getAllComments();
	public String updateComment(CommentsModel comment);
	public CommentsModel getByCommentId(String commentId);
	public String changePrivate(CommentsModel comment);
	public List<CommentsModel> getAllByParentCommentId(String parentCommentId);
	public List<CommentsModel> getAllByAnnouncementId(String announcementId);
	public List<CommentsModel> getAllByAssignmentId(String assignmentId);
	public List<CommentsModel> getByParentCommentId(String parentCommentId);
	public List<CommentsModel> getByAnnouncementId(String announcementId);
	public List<CommentsModel> getByAssignmentId(String assignmentId);
	public List<CommentsModel> getPrivateByParentCommentId(String parentCommentId);
	public List<CommentsModel> getPrivateByAnnouncementId(String announcementId);
	public List<CommentsModel> getPrivateByAssignmentId(String assignmentId);
	public String permDeleteComment(CommentsModel comment);
	public List<CommentListModel> getListModelByParentCommentId(String parentCommentId);
	public List<CommentListModel> getListModelByAnnouncementId(String announcementId);
	public List<CommentListModel> getListModelByAssignmentId(String assignmentId);
	public List<CommentListModel> getListModelPrivateByParentCommentId(String parentCommentId);
	public List<CommentListModel> getListModelPrivateByAnnouncementId(String announcementId);
	public List<CommentListModel> getListModelPrivateByAssignmentId(String assignmentId);
	

}
