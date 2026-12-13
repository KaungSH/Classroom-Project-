package com.classroom.ksh.service;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.ClassroomsModel;
import com.classroom.ksh.model.ScoresModel;
import com.classroom.ksh.repository.ScoresRepository;
import com.classroom.ksh.repository.interfaces.ClassroomsRepositoryInterface;
import com.classroom.ksh.service.interfaces.ClassroomsServiceInterface;
import com.classroom.ksh.service.mappers.ClassroomsMapper;
import com.classroom.ksh.viewentity.VClassroom;
import com.classroom.ksh.viewentity.VScores;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class ClassroomsService implements ClassroomsServiceInterface{
	
	private final ClassroomsRepositoryInterface classRepo;
	private final ClassroomsMapper classMapper;
	private final ScoresRepository scoreRepo;

	@Override
	public String saveClassroom(ClassroomsModel classroom) {
		return classRepo.saveClassroom(classMapper.toEntity(classroom));
	}

	@Override
	public List<ClassroomsModel> getAllClassrooms() {
		return classMapper.toModelsList(classRepo.getAllClassrooms());
	}

	@Override
	public String updateClassroom(ClassroomsModel classroom) {
		return classRepo.updateClassroom(classMapper.toEntity(classroom));
	}

	@Override
	public ClassroomsModel getByClassroomId(String classroomId) {
		Classrooms entity = classRepo.getByClassroomId(classroomId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return classMapper.toModel(entity);
	}
	
	@Override
	public ClassroomsModel getByClassroomIdUnchecked(String classroomId) {
		Classrooms entity = classRepo.getByClassroomId(classroomId);
		return classMapper.toModel(entity);
	}
	
	@Override
	public ClassroomsModel getArchivedByClassroomId(String classroomId) {
		Classrooms entity = classRepo.getArchivedByClassroomId(classroomId);
		return classMapper.toModel(entity);
	}
	
	@Override
	public ClassroomsModel getByClassroomIdForList(String classroomId) {
		return classMapper.toModel(classRepo.getByClassroomId(classroomId));
	}
	
	@Override
	public ClassroomsModel getArchivedByClassroomIdForList(String classroomId) {
		return classMapper.toModel(classRepo.getArchivedByClassroomId(classroomId));
	}

	@Override
	public ClassroomsModel getByTeacherCode(String teacherCode) {
		return classMapper.toModel(classRepo.getByTeacherCode(teacherCode));
	}

	@Override
	public ClassroomsModel getByStudentCode(String studentCode) {
		return classMapper.toModel(classRepo.getByStudentCode(studentCode));
	}

	@Override
	public String changeMarkVisibility(ClassroomsModel classroom) {
		return classRepo.changeMarkVisibility(classMapper.toEntity(classroom));
	}

	@Override
	public String changeStatus(ClassroomsModel classroom) {
		return classRepo.changeStatus(classMapper.toEntity(classroom));
	}

	@Override
	public String changeBanner(ClassroomsModel classroom) {
		return classRepo.changeBanner(classMapper.toEntity(classroom));
	}

	@Override
	public String permDeleteClassroom(ClassroomsModel classroom) {
		return classRepo.permDeleteClassroom(classMapper.toEntity(classroom));
	}

	@Override
	public List<ClassroomsModel> getByCreateById(String userId) {
		return classMapper.toModelsList(classRepo.getByCreateById(userId));
	}

	@Override
	public List<ClassroomsModel> getByClassroomStatus(ClassroomStatus status) {
		return classMapper.toModelsList(classRepo.getByClassroomStatus(status));
	}

	@Override
	public List<VClassroom> getClassroomViews() {
		return classRepo.getClassroomViews();
	}

	@Override
	public List<VClassroom> getClassroomViewsByUserId(String userId) {
		return classRepo.getClassroomViewsByUserId(userId);
	}

	@Override
	public VClassroom getClassroomViewByClassroomId(String classroomId) {
		VClassroom view =  classRepo.getClassroomViewByClassroomId(classroomId);
		
		if (view == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return view;
	}

	@Override
	public List<VScores> getScoresViews() {
		return classRepo.getScoresViews();
	}

	@Override
	public List<VScores> getScoresViewsByMembershipId(String membershipId) {
		return classRepo.getScoresViewsByMembershipId(membershipId);
	}

	@Override
	public List<VScores> getScoresViewsByAssignmentId(String assignmentId) {
		return classRepo.getScoresViewsByAssignmentId(assignmentId);
	}
	
	@Override
	public List<ScoresModel> getClassroomScores(String classroomId) {
		return scoreRepo.getClassroomScores(classroomId);
	}

}
