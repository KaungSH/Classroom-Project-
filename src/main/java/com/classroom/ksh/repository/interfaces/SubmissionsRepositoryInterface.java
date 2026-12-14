package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Submissions;
import com.classroom.ksh.enums.SubmissionStatus;
//import com.classroom.ksh.viewentity.VSubmissions;

public interface SubmissionsRepositoryInterface {
	public String saveSubmission(Submissions submission);
	public List<Submissions> getAllSubmissions();
	public List<Submissions> getAllUngradedSubmissions();
	public List<Submissions> getAllGradedSubmissions();
	public String updateSubmission(Submissions submission);
	public Submissions getBySubmissionId(String submissionId);
	public String gradeSubmission(Submissions submission);
	public List<Submissions> getByAssignmentId(String assignmentId);
	public List<Submissions> getGradedByAssignmentId(String assignmentId);
	public List<Submissions> getUnGradedByAssignmentId(String assignmentId);
	public List<Submissions> getBySubmissionStatusAndAssignmentId(SubmissionStatus status, String assignmentId);
	public String permDeleteSubmission(Submissions submission);
	public String historySubmission(Submissions submission);
//	public List<VSubmissions> getSubmissionsViews();
//	public VSubmissions getSubmissionsViewBySubmissionId(String submissionId);
	public Submissions getSpecificSubmissions(String assignmentId, String membershipId);
//	public List<VSubmissions> getSubmissionsViewsByAssignmentIdAndStatus(String assignmentId, SubmissionStatus status); 
	public List<Submissions> getByMembershipId(String membershipId);
	List<Submissions> getHistoryByAssignmentId(String assignmentId);

}
