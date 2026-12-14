package com.classroom.ksh.repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Assignments;
import com.classroom.ksh.repository.interfaces.AssignmentsRepositoryInterface;
//import com.classroom.ksh.viewentity.VAssignments;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class AssignmentsRepository implements AssignmentsRepositoryInterface{
	
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Override
	public String saveAssignment(Assignments assignment) {
		return (String) getSession().save(assignment);
	}

	@Override
	public List<Assignments> getAllAssignments() {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.isDeleted = false", Assignments.class).getResultList();
	}

	@Override
	public List<Assignments> getAllOpenAssignments() {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.isOpen = true and a.isDeleted = false", Assignments.class).getResultList();
	}

	@Override
	public List<Assignments> getAllAddedAssignments() {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.isAdded = true and a.isDeleted = false", Assignments.class).getResultList();
	}

	@Override
	public List<Assignments> getAllDeletedAssignments() {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.isDeleted = true", Assignments.class).getResultList();
	}

	@Override
	public String updateAssignment(Assignments assignment) {
		getSession().update(assignment);
		return assignment.getAssignmentId();
	}

	@Override
	public Assignments getByAssignmentId(String assignmentId) {
		return getSession().get(Assignments.class, assignmentId);
	}

	@Override
	public String deleteAssignment(Assignments assignment) {
		getSession().createQuery("update Assignments set isDeleted = true, deletedBy = :deletedBy, deletedAt = :deletedAt where assignmentId = :id").setParameter("id", assignment.getAssignmentId()).setParameter("deletedBy", assignment.getDeletedBy()).setParameter("deletedAt", LocalDateTime.now()).executeUpdate();
	    return assignment.getAssignmentId();
	}
	
	@Override
	public String recoverAssignment(Assignments assignment) {
		getSession().createQuery("update Assignments set isDeleted = false, deletedBy = :deletedBy, deletedAt = :deletedAt where assignmentId = :id").setParameter("id", assignment.getAssignmentId()).setParameter("deletedBy", null).setParameter("deletedAt", null).executeUpdate();
	    return assignment.getAssignmentId();
	}

	@Override
	public String addAssignment(Assignments assignment) {
		getSession().createQuery("update Assignments set isAdded = true, isOpen = false  where assignmentId = :id").setParameter("id", assignment.getAssignmentId()).executeUpdate();
	    return assignment.getAssignmentId();
	}

	@Override
	public String permDeleteAssignment(Assignments assignment) {
		Assignments managed = getSession().get(Assignments.class, assignment.getAssignmentId());
		if (managed != null) {
			getSession().remove(managed);
		} else {
			getSession().remove(assignment);
		}
		return assignment.getAssignmentId();
	}

	@Override
	public List<Assignments> getByClassroomId(String classroomId) {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.classroom.classroomId = :classroomId and a.isDeleted = false", Assignments.class).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public List<Assignments> getByClassroomIdAndMembershipId(String membershipId) {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.membership.membershipId = :membershipId and a.isDeleted = false", Assignments.class).setParameter("membershipId", membershipId).getResultList();
	}

	@Override
	public List<Assignments> getDeletedByClassroomId(String classroomId) {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.classroom.classroomId = :classroomId and a.isDeleted = true order by a.deletedAt desc", Assignments.class).setParameter("classroomId", classroomId).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public List<Assignments> getDeletedByClassroomIdAndMembershipId(String membershipId) {
		return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.deletedBy.membershipId = :membershipId and a.isDeleted = true order by a.deletedAt desc", Assignments.class).setParameter("membershipId", membershipId).getResultList();
	}

//	@Override
//	public List<VAssignments> getAssignmentViews() {
//		return getSession().createQuery("from VAssignments", VAssignments.class).getResultList();
//	}
//
//	@Override
//	public List<VAssignments> getAssignmentViewsByMembershipId(String membershipId) {
//		return getSession().createQuery("from VAssignments where membershipId = :membershipId", VAssignments.class).setParameter("membershipId", membershipId).getResultList();
//	}
//
//	@Override
//	public List<VAssignments> getAssignmentViewsByClassroomId(String classroomId) {
//		return getSession().createQuery("from VAssignments where classroomId = :classroomId", VAssignments.class).setParameter("classroomId", classroomId).getResultList();
//	}
//
//	@Override
//	public VAssignments getAssignmentViewByAssignmentId(String assignmentId) {
//		return getSession().createQuery("from VAssignments where assignmentId = :assignmentId", VAssignments.class).setParameter("assignmentId", assignmentId).getSingleResult();
//	}

	@Override
	public List<Assignments> getDueByClassroomId(String classroomId) {
	    return getSession().createQuery("select distinct a from Assignments a join fetch a.classroom join fetch a.membership where a.classroom.classroomId = :classroomId and a.isDeleted = false and a.dueDate > :today and a.dueDate <= :maxDate", Assignments.class).setParameter("classroomId", classroomId).setParameter("today", LocalDate.now()).setParameter("maxDate", LocalDate.now().plusDays(7)).getResultList();
	}

}