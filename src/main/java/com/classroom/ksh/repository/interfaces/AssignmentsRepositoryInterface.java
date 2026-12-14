package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Assignments;
//import com.classroom.ksh.viewentity.VAssignments;

public interface AssignmentsRepositoryInterface {
	public String saveAssignment(Assignments assignment);
	public List<Assignments> getAllAssignments();
	public List<Assignments> getAllOpenAssignments();
	public List<Assignments> getAllAddedAssignments();
	public List<Assignments> getAllDeletedAssignments();
	public String updateAssignment(Assignments assignment);
	public Assignments getByAssignmentId(String assignmentId);
	public String deleteAssignment(Assignments assignment);
	public String recoverAssignment(Assignments assignment);
	public String addAssignment(Assignments assignment);
	public String permDeleteAssignment(Assignments assignment);
	public List<Assignments> getByClassroomId(String classroomId);
	public List<Assignments> getByClassroomIdAndMembershipId(String membershipId);
	public List<Assignments> getDeletedByClassroomId(String classroomId);
	public List<Assignments> getDeletedByClassroomIdAndMembershipId(String membershipId);
//	public List<VAssignments> getAssignmentViews();
//	public List<VAssignments> getAssignmentViewsByMembershipId(String membershipId);
//	public List<VAssignments> getAssignmentViewsByClassroomId(String classroomId);
//	public VAssignments getAssignmentViewByAssignmentId(String assignmentId);
	public List<Assignments> getDueByClassroomId(String classroomId);

}
