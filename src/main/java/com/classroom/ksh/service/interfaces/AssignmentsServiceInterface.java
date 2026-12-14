package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.model.AssignmentsModel;
//import com.classroom.ksh.viewentity.VAssignments;

public interface AssignmentsServiceInterface {
	public String saveAssignment(AssignmentsModel assignment);
	public List<AssignmentsModel> getAllAllAssignments();
	public List<AssignmentsModel> getAllAssignments();
	public List<AssignmentsModel> getAllOpenAssignments();
	public List<AssignmentsModel> getAllAddedAssignments();
	public List<AssignmentsModel> getAllDeletedAssignments();
	public String updateAssignment(AssignmentsModel assignment);
	public AssignmentsModel getByAssignmentId(String assignmentId);
	public String deleteAssignment(AssignmentsModel assignment);
	public String recoverAssignment(AssignmentsModel assignment);
	public String addAssignment(AssignmentsModel assignment);
	public String permDeleteAssignment(AssignmentsModel assignment);
	public List<AssignmentsModel> getAllByClassroomId(String classroomId);
	public List<AssignmentsModel> getAllByMemAndClassId(String membershipId);
	public List<AssignmentsModel> getByClassroomId(String classroomId);
	public List<AssignmentsModel> getByMemAndClassId(String membershipId);
	public List<AssignmentsModel> getDeletedByClassroomId(String classroomId);
	public List<AssignmentsModel> getDeletedByMemAndClassId(String membershipId);
//	public List<VAssignments> getAssignmentViews();
//	public List<VAssignments> getAssignmentViewsByMembershipId(String membershipId);
//	public List<VAssignments> getAssignmentViewsByClassroomId(String classroomId);
//	public VAssignments getAssignmentViewByAssignmentId(String assignmentId);
	public List<AssignmentsModel> getDueByClassroomId(String classroomId);

}
