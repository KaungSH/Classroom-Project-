package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.repository.interfaces.ClassroomsRepositoryInterface;
import com.classroom.ksh.viewentity.VClassroom;
import com.classroom.ksh.viewentity.VScores;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class ClassroomsRepository implements ClassroomsRepositoryInterface{
	
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}
	
	@Override
	public String saveClassroom(Classrooms classroom) {
		return (String) getSession().save(classroom);
	}

	@Override
	public List<Classrooms> getAllClassrooms() {
		return getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy", Classrooms.class).getResultList();
	}

	@Override
	public String updateClassroom(Classrooms classroom) {
		getSession().update(classroom);
		return classroom.getClassroomId();
	}

	@Override
	public Classrooms getByClassroomId(String classroomId) {
		List<Classrooms> list = getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.classroomId = :classroomId and c.classroomStatus != 'ARCHIVED'", Classrooms.class).setParameter("classroomId", classroomId).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}
	
	@Override
	public Classrooms getArchivedByClassroomId(String classroomId) {
		List<Classrooms> list = getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.classroomId = :classroomId and c.classroomStatus = 'ARCHIVED'", Classrooms.class).setParameter("classroomId", classroomId).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}

	@Override
	public Classrooms getByTeacherCode(String teacherCode) {
		List<Classrooms> list = getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.teacherCode = :teacherCode and c.classroomStatus != 'ARCHIVED'", Classrooms.class).setParameter("teacherCode", teacherCode).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}

	@Override
	public Classrooms getByStudentCode(String studentCode) {
		List<Classrooms> list = getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.studentCode = :studentCode and c.classroomStatus != 'ARCHIVED'", Classrooms.class).setParameter("studentCode", studentCode).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}

	@Override
	public String changeMarkVisibility(Classrooms classroom) {
		getSession().createQuery("update Classrooms set markVisibility = :markVisibility where classroomId = :id").setParameter("markVisibility", classroom.getMarkVisibility()).setParameter("id", classroom.getClassroomId()).executeUpdate();
	    return classroom.getClassroomId();
	}

	@Override
	public String changeStatus(Classrooms classroom) {
		getSession().createQuery("update Classrooms set classroomStatus = :classroomStatus where classroomId = :id").setParameter("classroomStatus", classroom.getClassroomStatus()).setParameter("id", classroom.getClassroomId()).executeUpdate();
	    return classroom.getClassroomId();
	}

	@Override
	public String changeBanner(Classrooms classroom) {
		getSession().createQuery("update Classrooms set classroomBannerPath = :classroomBannerPath where classroomId = :id").setParameter("classroomBannerPath", classroom.getClassroomBannerPath()).setParameter("id", classroom.getClassroomId()).executeUpdate();
	    return classroom.getClassroomId();
	}

	@Override
	public String permDeleteClassroom(Classrooms classroom) {
		getSession().remove(classroom);
		return classroom.getClassroomId();
	}

	@Override
	public List<Classrooms> getByCreateById(String userId) {
		return getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.createdBy.userId = :userId and c.classroomStatus != 'ARCHIVED'", Classrooms.class).setParameter("userId", userId).getResultList();
	}

	@Override
	public List<Classrooms> getByClassroomStatus(ClassroomStatus status) {
		return getSession().createQuery("select distinct c from Classrooms c join fetch c.createdBy where c.classroomStatus = :classroomStatus", Classrooms.class).setParameter("classroomStatus", status).getResultList();
	}

	@Override
	public List<VClassroom> getClassroomViews() {
		return getSession().createQuery("from VClassroom", VClassroom.class).getResultList();
	}

	@Override
	public List<VClassroom> getClassroomViewsByUserId(String userId) {
		return getSession().createQuery("from VClassroom where userId = :userId", VClassroom.class).setParameter("userId", userId).getResultList();
	}

	@Override
	public VClassroom getClassroomViewByClassroomId(String classroomId) {
		return getSession().createQuery("from VClassroom where classroomId = :classroomId", VClassroom.class).setParameter("classroomId", classroomId).getSingleResult();
	}

	@Override
	public List<VScores> getScoresViews() {
		return getSession().createQuery("from VScores", VScores.class).getResultList();
	}

	@Override
	public List<VScores> getScoresViewsByMembershipId(String membershipId) {
		return getSession().createQuery("from VScores where membershipId = :membershipId", VScores.class).setParameter("membershipId", membershipId).getResultList();
	}

	@Override
	public List<VScores> getScoresViewsByAssignmentId(String assignmentId) {
		return getSession().createQuery("from VScores where assignmentId = :assignmentId", VScores.class).setParameter("assignmentId", assignmentId).getResultList();
	}

}