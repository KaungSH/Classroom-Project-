package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Submissions;
import com.classroom.ksh.enums.SubmissionStatus;
import com.classroom.ksh.repository.interfaces.SubmissionsRepositoryInterface;
//import com.classroom.ksh.viewentity.VSubmissions;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class SubmissionsRepository implements SubmissionsRepositoryInterface{

	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}
	
	@Override
	public String saveSubmission(Submissions submission) {
		return (String) getSession().save(submission);
	}

	@Override
	public List<Submissions> getAllSubmissions() {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership", Submissions.class).getResultList();
	}

	@Override
	public List<Submissions> getAllUngradedSubmissions() {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.isGraded = false", Submissions.class).getResultList();
	}

	@Override
	public List<Submissions> getAllGradedSubmissions() {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.isGraded = true", Submissions.class).getResultList();
	}

	@Override
	public String updateSubmission(Submissions submission) {
		getSession().update(submission);
		return submission.getSubmissionId();
	}

	@Override
	public Submissions getBySubmissionId(String submissionId) {
		return getSession().get(Submissions.class, submissionId);
	}

	@Override
	public String gradeSubmission(Submissions submission) {
		 getSession().createQuery("update Submissions s set s.marks = :marks, s.isGraded = true, s.feedback = :feedback where s.submissionId = :id").setParameter("marks", submission.getMarks()).setParameter("feedback", submission.getFeedback()).setParameter("id", submission.getSubmissionId()).executeUpdate();
		 return submission.getSubmissionId();
	}

	@Override
	public List<Submissions> getByAssignmentId(String assignmentId) {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.assignment.assignmentId = :assignmentId and s.status != 'HISTORY'", Submissions.class).setParameter("assignmentId", assignmentId).getResultList();
	}
	
	@Override
	public List<Submissions> getHistoryByAssignmentId(String assignmentId) {
	    return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.assignment.assignmentId = :assignmentId and s.status = :status order by s.submittedAt asc", Submissions.class).setParameter("assignmentId", assignmentId).setParameter("status", SubmissionStatus.HISTORY).getResultList();
	}

	@Override
	public List<Submissions> getGradedByAssignmentId(String assignmentId) {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.assignment.assignmentId = :assignmentId and s.isGraded = true ORDER BY submitted_at ASC", Submissions.class).setParameter("assignment", assignmentId).getResultList();
	}

	@Override
	public List<Submissions> getUnGradedByAssignmentId(String assignmentId) {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.assignment.assignmentId = :assignmentId and s.isGraded = false", Submissions.class).setParameter("assignment", assignmentId).getResultList();
	}

	@Override
	public List<Submissions> getBySubmissionStatusAndAssignmentId(SubmissionStatus status, String assignmentId) {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.status = :status and s.assignment.assignmentId = :assignmentId", Submissions.class).setParameter("assignment", assignmentId).setParameter("status", status).getResultList();
	}

	@Override
	public String permDeleteSubmission(Submissions submission) {
		System.out.println("Permdelete!");
		
	    if (submission == null) {
	        return null;
	    }
	    String id = submission.getSubmissionId();
	    Submissions managed = getSession().contains(submission)
	            ? submission
	            : (Submissions) getSession().merge(submission);
	    getSession().remove(managed);
	    return id;
	}

	@Override
	public String historySubmission(Submissions submission) {
		 getSession().createQuery("update Submissions s set s.status = :status where s.submissionId = :id").setParameter("status", SubmissionStatus.HISTORY).setParameter("id", submission.getSubmissionId()).executeUpdate();
		 return submission.getSubmissionId();
	}

//	@Override
//	public List<VSubmissions> getSubmissionsViews() {
//		return getSession().createQuery("from VSubmissions", VSubmissions.class).getResultList();
//	}
//
//	@Override
//	public VSubmissions getSubmissionsViewBySubmissionId(String submissionId) {
//		return getSession().createQuery("from VSubmissions where submissionId = :submissionId", VSubmissions.class).setParameter("submissionId", submissionId).getSingleResult();
//	}

	@Override
	public Submissions getSpecificSubmissions(String assignmentId, String membershipId) {
		List<Submissions> entities = getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.assignment.assignmentId = :assignmentId and s.membership.membershipId = :membershipId and s.status != 'HISTORY'", Submissions.class).setParameter("membershipId", membershipId).setParameter("assignmentId", assignmentId).getResultList();
		return entities.isEmpty() ? null : entities.get(0);
	}

//	@Override
//	public List<VSubmissions> getSubmissionsViewsByAssignmentIdAndStatus(String assignmentId, SubmissionStatus status) {
//		return getSession().createQuery("from VSubmissions where assignmentId = :assignmentId and status = :status", VSubmissions.class).setParameter("status", status).setParameter("assignmentId", assignmentId).getResultList();
//	}

	@Override
	public List<Submissions> getByMembershipId(String membershipId) {
		return getSession().createQuery("select distinct s from Submissions s join fetch s.assignment join fetch s.membership where s.membershipId.membershipId = :membershipId", Submissions.class).setParameter("membershipId", membershipId).getResultList();
	}

}