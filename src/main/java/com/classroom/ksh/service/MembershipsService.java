package com.classroom.ksh.service;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;
import com.classroom.ksh.service.mappers.MembershipsMapper;
import com.classroom.ksh.viewentity.VMemberships;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class MembershipsService implements MembershipsServiceInterface {
	
	private final MembershipsRepositoryInterface memRepo;
	private final MembershipsMapper memMapper;

	@Override
	public String saveMembership(MembershipsModel membership) {
		return memRepo.saveMembership(memMapper.toEntity(membership));
	}

	@Override
	public List<MembershipsModel> getAllMemberships() {
		return memMapper.toModelList(memRepo.getAllMemberships());
	}

	@Override
	public String updateMembership(MembershipsModel membership) {
		return memRepo.updateMembership(memMapper.toEntity(membership));
	}

	@Override
	public MembershipsModel getByMembershipId(String membershipId) {
		Memberships entity = memRepo.getByMembershipId(membershipId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Membership");
		}
		return memMapper.toModel(entity);
	}

	@Override
	public String changeRole(MembershipsModel membership) {
		return memRepo.changeRole(memMapper.toEntity(membership));
	}

	@Override
	public String changeStatus(MembershipsModel membership) {
		return memRepo.changeStatus(memMapper.toEntity(membership));
	}

	@Override
	public String permDeleteMembership(MembershipsModel membership) {
		return memRepo.permDeleteMembership(memMapper.toEntity(membership));
	}

	@Override
	public List<MembershipsModel> getByUserId(String userId) {
		return memMapper.toModelList(memRepo.getByUserId(userId));
	}

	@Override
	public List<MembershipsModel> getByClassroomId(String classroomId) {
		return memMapper.toModelList(memRepo.getByClassroomId(classroomId));
	}
	
	@Override
	public MembershipsModel getByUserIdAndClassroomId(String userId, String classroomId) {
		Memberships entity = memRepo.getByUserIdAndClassroomId(userId, classroomId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Membership");
		}
		return memMapper.toModel(entity);
	}
	
	@Override
	public MembershipsModel getByUserIdAndClassroomIdWithoutCheck(String userId, String classroomId) {
		return memMapper.toModel(memRepo.getByUserIdAndClassroomId(userId, classroomId));
	}
	
	@Override
	public MembershipsModel getUnjoinedByUserIdAndClassroomId(String userId, String classroomId) { 
		return memMapper.toModel(memRepo.getUnjoinedByUserIdAndClassroomId(userId, classroomId));
	}
	
	@Override
	public String unjoinClassroom(MembershipsModel model) {
		return memRepo.unjoinClassroom(memMapper.toEntity(model));
	}
	
	@Override
	public String rejoinClassroom(MembershipsModel model) {
		return memRepo.rejoinClassroom(memMapper.toEntity(model));
	}

	@Override
	public List<MembershipsModel> getByMembershipStatus(MembershipStatus status) {
		return memMapper.toModelList(memRepo.getByMembershipStatus(status));
	}

	@Override
	public List<MembershipsModel> getByMembershipRole(String userId, MembershipRole role) {
		return memMapper.toModelList(memRepo.getByMembershipRole(userId, role));
	}

	@Override
	public List<MembershipsModel> getByMembershipStatusAndRole(MembershipStatus status, MembershipRole role) {
		return memMapper.toModelList(memRepo.getByMembershipStatusAndRole(status, role));
	}

	@Override
	public List<VMemberships> getMembershipsViews() {
		return memRepo.getMembershipsViews();
	}

	@Override
	public List<VMemberships> getMembershipsViewsByUserId(String userId) {
		return memRepo.getMembershipsViewsByUserId(userId);
	}

	@Override
	public List<VMemberships> getMembershipsViewsByClassroomId(String classroomId) {
		return memRepo.getMembershipsViewsByClassroomId(classroomId);
	}

	@Override
	public VMemberships getMembershipsViewsByMembershipId(String membershipId) {
		VMemberships view = memRepo.getMembershipsViewsByMembershipId(membershipId);
		if (view == null) {
			 throw new ResourceNotFoundException("Classroom");
		}
		return view;
	}

}
