package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.viewentity.VClassroom;
import com.classroom.ksh.viewentity.VScores;

public interface ClassroomsRepositoryInterface {
	public String saveClassroom(Classrooms classroom);
	public List<Classrooms> getAllClassrooms();
	public String updateClassroom(Classrooms classroom);
	public Classrooms getByClassroomId(String classroomId);
	public Classrooms getArchivedByClassroomId(String classroomId);
	public Classrooms getByTeacherCode(String teacherCode);
	public Classrooms getByStudentCode(String studentCode);
	public String changeMarkVisibility(Classrooms classroom);
	public String changeStatus(Classrooms classroom);
	public String changeBanner(Classrooms classroom);
	public String permDeleteClassroom(Classrooms classroom);
	public List<Classrooms> getByCreateById(String userId);
	public List<Classrooms> getByClassroomStatus(ClassroomStatus status);
	public List<VClassroom> getClassroomViews();
	public List<VClassroom> getClassroomViewsByUserId(String userId);
	public VClassroom getClassroomViewByClassroomId(String classroomId);
	public List<VScores> getScoresViews();
	public List<VScores> getScoresViewsByMembershipId(String membershipId);
	public List<VScores> getScoresViewsByAssignmentId(String assignmentId);

}
