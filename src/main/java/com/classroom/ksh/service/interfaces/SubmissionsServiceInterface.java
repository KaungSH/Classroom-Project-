package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.model.SubmissionsModel;
//import com.classroom.ksh.viewentity.VSubmissions;
import com.classroom.ksh.enums.SubmissionStatus;

public interface SubmissionsServiceInterface {
	public String saveSubmission(SubmissionsModel submission);
	public List<SubmissionsModel> getAllSubmissions();
	public List<SubmissionsModel> getAllUngradedSubmissions();
	public List<SubmissionsModel> getAllGradedSubmissions();
	public String updateSubmission(SubmissionsModel submission);
	public SubmissionsModel getBySubmissionId(String submissionId);
	public String gradeSubmission(SubmissionsModel submission);
	public List<SubmissionsModel> getByAssignmentId(String assignmentId);
	public List<SubmissionsModel> getGradedByAssignmentId(String assignmentId);
	public List<SubmissionsModel> getUnGradedByAssignmentId(String assignmentId);
	public List<SubmissionsModel> getBySubmissionStatusAndAssignmentId(SubmissionStatus status, String assignmentId);
	public String permDeleteSubmission(SubmissionsModel submission);
	public String historySubmission(SubmissionsModel submission);
//	public List<VSubmissions> getSubmissionsViews();
//	public VSubmissions getSubmissionsViewBySubmissionId(String submissionId);
	public SubmissionsModel getSpecificSubmissions(String assignmentId, String membershipId);
//	public List<VSubmissions> getSubmissionsViewsByAssignmentIdAndStatus(String assignmentId, SubmissionStatus status); 
	public List<SubmissionsModel> getByMembershipId(String membershipId);
	public SubmissionsModel autoGenSubmission(String assignmentId, String membershipId, String gradedBy);
	List<SubmissionsModel> getHistoryByAssignmentId(String assignmentId);

}
