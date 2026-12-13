package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Comments;

public interface CommentsRepositoryInterface {
	public String saveComment(Comments comment);
	public List<Comments> getAllComments();
	public String updateComment(Comments comment);
	public Comments getByCommentId(String commentId);
	public String changePrivate(Comments comment);
	public List<Comments> getByParentCommentId(String parentCommentId);
	public List<Comments> getByAnnouncementId(String announcementId);
	public List<Comments> getByAssignmentId(String assignmentId);
	public List<Comments> getPrivateByParentCommentId(String parentCommentId);
	public List<Comments> getPrivateByAnnouncementId(String announcementId);
	public List<Comments> getPrivateByAssignmentId(String assignmentId);
	public String permDeleteComment(Comments comment);

}
