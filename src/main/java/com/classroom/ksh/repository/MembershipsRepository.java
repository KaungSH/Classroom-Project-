package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.viewentity.VMemberships;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class MembershipsRepository implements MembershipsRepositoryInterface{
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Override
	public String saveMembership(Memberships membership) {
		return (String) getSession().save(membership);
	}

	@Override
	public List<Memberships> getAllMemberships() {
		return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user", Memberships.class).getResultList();
	}

	@Override
	public String updateMembership(Memberships membership) {
		getSession().update(membership);
		return membership.getMembershipId();
	}

	@Override
	public Memberships getByMembershipId(String membershipId) {
		return getSession().get(Memberships.class, membershipId);
	}

	@Override
	public String changeRole(Memberships membership) {
		getSession().createQuery("update Memberships set role = :role where membershipId = :id").setParameter("role", membership.getRole()).setParameter("id", membership.getMembershipId()).executeUpdate();
	    return  membership.getMembershipId();
	}

	@Override
	public String changeStatus(Memberships membership) {
		getSession().createQuery("update Memberships set status = :status where membershipId = :id").setParameter("status", membership.getStatus()).setParameter("id", membership.getMembershipId()).executeUpdate();
	    return membership.getMembershipId();
	}

	@Override
	public String permDeleteMembership(Memberships membership) {
		getSession().remove(membership);
		return membership.getMembershipId();
	}

	@Override
	public List<Memberships> getByUserId(String userId) {
		return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.user.userId = :userId and m.isUnjoined = false", Memberships.class).setParameter("userId", userId).getResultList();
	}

	@Override
	public List<Memberships> getByClassroomId(String classroomId) {
		return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.classroom.classroomId = :classroomId and m.isUnjoined = false", Memberships.class).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public Memberships getByUserIdAndClassroomId(String userId, String classroomId) {
		List<Memberships> entities = getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.classroom.classroomId = :classroomId and m.user.userId = :userId and m.isUnjoined = false", Memberships.class).setParameter("userId", userId).setParameter("classroomId", classroomId).getResultList();
		return entities.isEmpty() ? null : entities.get(0);
	}
	
	@Override
	public Memberships getUnjoinedByUserIdAndClassroomId(String userId, String classroomId) {
		List<Memberships> entities = getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.classroom.classroomId = :classroomId and m.user.userId = :userId and m.isUnjoined = true", Memberships.class).setParameter("userId", userId).setParameter("classroomId", classroomId).getResultList();
		return entities.isEmpty() ? null : entities.get(0);
	}
	
	@Override
	public String rejoinClassroom(Memberships membership) {
		getSession().createQuery("update Memberships set isUnjoined = false where membershipId = :id").setParameter("id", membership.getMembershipId()).executeUpdate();
	    return membership.getMembershipId();
	}
	
	@Override
	public String unjoinClassroom(Memberships membership) {
		getSession().createQuery("update Memberships set isUnjoined = true where membershipId = :id").setParameter("id", membership.getMembershipId()).executeUpdate();
	    return membership.getMembershipId();
	}
	
	@Override
	public List<Memberships> getByMembershipStatus(MembershipStatus status) {
		return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.status = :status", Memberships.class).setParameter("status", status).getResultList();
	}

	@Override
	public List<Memberships> getByMembershipRole(String userId, MembershipRole role) {
		return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.role = :role and m.user.userId = :userId and m.isUnjoined = false", Memberships.class).setParameter("userId", userId).setParameter("role", role).getResultList();
	}

	@Override
	public List<Memberships> getByMembershipStatusAndRole(MembershipStatus status, MembershipRole role) {
	    return getSession().createQuery("select distinct m from Memberships m join fetch m.classroom join fetch m.user where m.status = :status and m.role = :role", Memberships.class).setParameter("status", status).setParameter("role", role).getResultList();
	}

	@Override
	public List<VMemberships> getMembershipsViews() {
		return getSession().createQuery("from VMemberships", VMemberships.class).getResultList();
	}

	@Override
	public List<VMemberships> getMembershipsViewsByUserId(String userId) {
		return getSession().createQuery("from VMemberships where userId = :userId", VMemberships.class).setParameter("userId", userId).getResultList();
	}

	@Override
	public List<VMemberships> getMembershipsViewsByClassroomId(String classroomId) {
		return getSession().createQuery("from VMemberhsips where classroomId = :classroomId", VMemberships.class).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public VMemberships getMembershipsViewsByMembershipId(String membershipId) {
		return getSession().createQuery("from VMemberships where membershipId = :membershipId", VMemberships.class).setParameter("membershipId", membershipId).getSingleResult();
	}


}