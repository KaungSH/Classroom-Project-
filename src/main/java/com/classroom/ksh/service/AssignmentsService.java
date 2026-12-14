package com.classroom.ksh.service;

import java.util.ArrayList;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Assignments;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.repository.interfaces.AssignmentsRepositoryInterface;
import com.classroom.ksh.service.interfaces.AssignmentsServiceInterface;
import com.classroom.ksh.service.mappers.AssignmentsMapper;
//import com.classroom.ksh.viewentity.VAssignments;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class AssignmentsService implements AssignmentsServiceInterface {
	
	private final AssignmentsRepositoryInterface assignRepo;
	private final AssignmentsMapper assignMapper;

	@Override
	public String saveAssignment(AssignmentsModel assignment) {
		return assignRepo.saveAssignment(assignMapper.toEntity(assignment));
	}

	@Override
	public List<AssignmentsModel> getAllAllAssignments() {
		List<AssignmentsModel> models = new ArrayList<AssignmentsModel>();
		models.addAll(assignMapper.toModelList(assignRepo.getAllAssignments()));
		models.addAll(assignMapper.toModelList(assignRepo.getAllOpenAssignments()));
		models.addAll(assignMapper.toModelList(assignRepo.getAllAddedAssignments()));
		models.addAll(assignMapper.toModelList(assignRepo.getAllDeletedAssignments()));
		return models;
	}

	@Override
	public List<AssignmentsModel> getAllAssignments() {
		return assignMapper.toModelList(assignRepo.getAllAssignments());
	}

	@Override
	public List<AssignmentsModel> getAllOpenAssignments() {
		return assignMapper.toModelList(assignRepo.getAllOpenAssignments());
	}

	@Override
	public List<AssignmentsModel> getAllAddedAssignments() {
		return assignMapper.toModelList(assignRepo.getAllAddedAssignments());
	}

	@Override
	public List<AssignmentsModel> getAllDeletedAssignments() {
		return assignMapper.toModelList(assignRepo.getAllDeletedAssignments());
	}

	@Override
	public String updateAssignment(AssignmentsModel assignment) {
		return assignRepo.updateAssignment(assignMapper.toEntity(assignment));
	}

	@Override
	public AssignmentsModel getByAssignmentId(String assignmentId) {
		Assignments entity = assignRepo.getByAssignmentId(assignmentId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return assignMapper.toModel(entity);
	}

	@Override
	public String deleteAssignment(AssignmentsModel assignment) {
		return assignRepo.deleteAssignment(assignMapper.toEntity(assignment));
	}
	
	@Override
	public String recoverAssignment(AssignmentsModel assignment) {
		return assignRepo.recoverAssignment(assignMapper.toEntity(assignment));
	}

	@Override
	public String addAssignment(AssignmentsModel assignment) {
		return assignRepo.addAssignment(assignMapper.toEntity(assignment));
	}

	@Override
	public String permDeleteAssignment(AssignmentsModel assignment) {
		return assignRepo.permDeleteAssignment(assignMapper.toEntity(assignment));
	}

	@Override
	public List<AssignmentsModel> getAllByClassroomId(String classroomId) {
		List<AssignmentsModel> models = new ArrayList<AssignmentsModel>();
		models.addAll(assignMapper.toModelList(assignRepo.getByClassroomId(classroomId)));
		models.addAll(assignMapper.toModelList(assignRepo.getDeletedByClassroomId(classroomId)));
		return models;
	}

	@Override
	public List<AssignmentsModel> getAllByMemAndClassId(String membershipId) {
		List<AssignmentsModel> models = new ArrayList<AssignmentsModel>();
		models.addAll(assignMapper.toModelList(assignRepo.getByClassroomIdAndMembershipId(membershipId)));
		models.addAll(assignMapper.toModelList(assignRepo.getDeletedByClassroomIdAndMembershipId(membershipId)));
		return models;
	}

	@Override
	public List<AssignmentsModel> getByClassroomId(String classroomId) {
		return assignMapper.toModelList(assignRepo.getByClassroomId(classroomId));
	}

	@Override
	public List<AssignmentsModel> getByMemAndClassId(String membershipId) {
		return assignMapper.toModelList(assignRepo.getByClassroomIdAndMembershipId(membershipId));
	}

	@Override
	public List<AssignmentsModel> getDeletedByClassroomId(String classroomId) {
		return assignMapper.toModelList(assignRepo.getDeletedByClassroomId(classroomId));
	}

	@Override
	public List<AssignmentsModel> getDeletedByMemAndClassId(String membershipId) {
		return assignMapper.toModelList(assignRepo.getDeletedByClassroomIdAndMembershipId(membershipId));
	}

//	@Override
//	public List<VAssignments> getAssignmentViews() {
//		return assignRepo.getAssignmentViews();
//	}
//
//	@Override
//	public List<VAssignments> getAssignmentViewsByMembershipId(String membershipId) {
//		return assignRepo.getAssignmentViewsByMembershipId(membershipId);
//	}
//
//	@Override
//	public List<VAssignments> getAssignmentViewsByClassroomId(String classroomId) {
//		return assignRepo.getAssignmentViewsByClassroomId(classroomId);
//	}
//
//	@Override
//	public VAssignments getAssignmentViewByAssignmentId(String assignmentId) {
//		return assignRepo.getAssignmentViewByAssignmentId(assignmentId);
//	}
	
	@Override
	public List<AssignmentsModel> getDueByClassroomId(String classroomId) {
		return assignMapper.toModelList(assignRepo.getDueByClassroomId(classroomId));
	}

}
