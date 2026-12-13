package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.model.ClassroomsModel;
import com.classroom.ksh.model.ScoresModel;
import com.classroom.ksh.viewentity.VClassroom;
import com.classroom.ksh.viewentity.VScores;

public interface ClassroomsServiceInterface {
	public String saveClassroom(ClassroomsModel classroom);
	public List<ClassroomsModel> getAllClassrooms();
	public String updateClassroom(ClassroomsModel classroom);
	public ClassroomsModel getByClassroomId(String classroomId);
	public ClassroomsModel getArchivedByClassroomId(String classroomId);
	public ClassroomsModel getByClassroomIdForList(String classroomId);
	public ClassroomsModel getArchivedByClassroomIdForList(String classroomId);
	public ClassroomsModel getByTeacherCode(String teacherCode);
	public ClassroomsModel getByStudentCode(String studentCode);
	public String changeMarkVisibility(ClassroomsModel classroom);
	public String changeStatus(ClassroomsModel classroom);
	public String changeBanner(ClassroomsModel classroom);
	public String permDeleteClassroom(ClassroomsModel classroom);
	public List<ClassroomsModel> getByCreateById(String userId);
	public List<ClassroomsModel> getByClassroomStatus(ClassroomStatus status);
	public List<VClassroom> getClassroomViews();
	public List<VClassroom> getClassroomViewsByUserId(String userId);
	public VClassroom getClassroomViewByClassroomId(String classroomId);
	public List<VScores> getScoresViews();
	public List<VScores> getScoresViewsByMembershipId(String membershipId);
	public List<VScores> getScoresViewsByAssignmentId(String assignmentId);
	public List<ScoresModel> getClassroomScores(String classroomId);
	public ClassroomsModel getByClassroomIdUnchecked(String classroomId);

}
