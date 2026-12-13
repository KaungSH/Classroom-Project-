package com.classroom.ksh.service.interfaces;

import java.util.List;


import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.viewentity.VMemberships;

public interface MembershipsServiceInterface {
	public String saveMembership(MembershipsModel membership);
	public List<MembershipsModel> getAllMemberships();
	public String updateMembership(MembershipsModel membership);
	public MembershipsModel getByMembershipId(String membershipId);
	public String changeRole(MembershipsModel membership);
	public String changeStatus(MembershipsModel membership);
	public String permDeleteMembership(MembershipsModel membership);
	public List<MembershipsModel> getByUserId(String userId);
	public List<MembershipsModel> getByClassroomId(String classroomId);
	public MembershipsModel getByUserIdAndClassroomId(String userId, String classroomId);
	public List<MembershipsModel> getByMembershipStatus(MembershipStatus status);
	public List<MembershipsModel> getByMembershipRole(String userId, MembershipRole role);
	public List<MembershipsModel> getByMembershipStatusAndRole(MembershipStatus status, MembershipRole role);
	public List<VMemberships> getMembershipsViews();
	public List<VMemberships> getMembershipsViewsByUserId(String userId);
	public List<VMemberships> getMembershipsViewsByClassroomId(String classroomId);
	public VMemberships getMembershipsViewsByMembershipId(String membershipId);
	MembershipsModel getUnjoinedByUserIdAndClassroomId(String userId, String classroomId);
	String unjoinClassroom(MembershipsModel model);
	String rejoinClassroom(MembershipsModel model);
	MembershipsModel getByUserIdAndClassroomIdWithoutCheck(String userId, String classroomId);

}
