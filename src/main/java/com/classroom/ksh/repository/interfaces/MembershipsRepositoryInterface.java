package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.viewentity.VMemberships;

public interface MembershipsRepositoryInterface {
	public String saveMembership(Memberships membership);
	public List<Memberships> getAllMemberships();
	public String updateMembership(Memberships membership);
	public Memberships getByMembershipId(String membershipId);
	public String changeRole(Memberships membership);
	public String changeStatus(Memberships membership);
	public String permDeleteMembership(Memberships membership);
	public List<Memberships> getByUserId(String userId);
	public List<Memberships> getByClassroomId(String classroomId);
	public Memberships getByUserIdAndClassroomId(String userId, String classroomId);
	public List<Memberships> getByMembershipStatus(MembershipStatus status);
	public List<Memberships> getByMembershipRole(String userId, MembershipRole role);
	public List<Memberships> getByMembershipStatusAndRole(MembershipStatus status, MembershipRole role);
	public List<VMemberships> getMembershipsViews();
	public List<VMemberships> getMembershipsViewsByUserId(String userId);
	public List<VMemberships> getMembershipsViewsByClassroomId(String classroomId);
	public VMemberships getMembershipsViewsByMembershipId(String membershipId);
	public Memberships getUnjoinedByUserIdAndClassroomId(String userId, String classroomId);
	String rejoinClassroom(Memberships membership);
	String unjoinClassroom(Memberships membership);

}
