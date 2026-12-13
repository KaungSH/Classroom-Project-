package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Comments;
import com.classroom.ksh.repository.interfaces.CommentsRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class CommentsRepository implements CommentsRepositoryInterface{
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Override
	public String saveComment(Comments comment) {
		return (String) getSession().save(comment);
	}

	@Override
	public List<Comments> getAllComments() {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment", Comments.class).getResultList();
	}

	@Override
	public String updateComment(Comments comment) {
		getSession().update(comment);
		return comment.getCommentId();
	}

	@Override
	public Comments getByCommentId(String commentId) {
		return getSession().get(Comments.class, commentId);
	}

	@Override
	public String changePrivate(Comments comment) {
		getSession().createQuery("update Comments set isPrivate = true where commentId = :id").setParameter("id", comment.getCommentId()).executeUpdate();
	    return comment.getCommentId();
	}

	@Override
	public List<Comments> getByParentCommentId(String parentCommentId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.parentComment.commentId = :commentId and cm.isPrivate = false", Comments.class).setParameter("commentId", parentCommentId).getResultList();
	}

	@Override
	public List<Comments> getByAnnouncementId(String announcementId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.announcement.announcementId = :announcementId and cm.isPrivate = false", Comments.class).setParameter("announcementId", announcementId).getResultList();
	}

	@Override
	public List<Comments> getByAssignmentId(String assignmentId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.assignment.assignmentId = :assignmentId and cm.isPrivate = false", Comments.class).setParameter("assignmentId", assignmentId).getResultList();
	}

	@Override
	public List<Comments> getPrivateByParentCommentId(String parentCommentId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.parentComment.commentId = :commentId and cm.isPrivate = true", Comments.class).setParameter("commentId", parentCommentId).getResultList();
	}

	@Override
	public List<Comments> getPrivateByAnnouncementId(String announcementId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.announcement.announcementId = :announcementId and cm.isPrivate = true", Comments.class).setParameter("announcementId", announcementId).getResultList();
	}

	@Override
	public List<Comments> getPrivateByAssignmentId(String assignmentId) {
		return getSession().createQuery("select distinct cm from Comments cm join fetch cm.membership left join fetch cm.announcement left join fetch cm.assignment left join fetch cm.parentComment where cm.assignment.assignmentId = :assignmentId and cm.isPrivate = true", Comments.class).setParameter("assignmentId", assignmentId).getResultList();
	}

	@Override
	public String permDeleteComment(Comments comment) {
		getSession().remove(comment);
		return comment.getCommentId();
	}

}