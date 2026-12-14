package com.classroom.ksh.repository;

import java.time.LocalDateTime;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Announcements;
import com.classroom.ksh.repository.interfaces.AnnouncementsRepositoryInterface;
//import com.classroom.ksh.viewentity.VAnnouncements;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class AnnouncementsRepository implements AnnouncementsRepositoryInterface{
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Override
	public String saveAnnouncement(Announcements announcement) {
		return (String) getSession().save(announcement);
	}

	@Override
	public List<Announcements> getAllAnnouncements() {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.isDeleted = false", Announcements.class).getResultList();
	}

	@Override
	public List<Announcements> getAllDeletedAnnouncements() {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.isDeleted = true", Announcements.class).getResultList();
	}

	@Override
	public String updateAnnouncement(Announcements announcement) {
		getSession().update(announcement);
		return announcement.getAnnouncementId();
	}

	@Override
	public Announcements getByAnnouncementId(String announcementId) {
		return getSession().get(Announcements.class, announcementId);
	}

	@Override
	public String deleteAnnouncement(Announcements announcement) {
		getSession().createQuery("update Announcements set isDeleted = true, deletedBy = :deletedBy, deletedAt = :deletedAt where announcementId = :id").setParameter("id", announcement.getAnnouncementId()).setParameter("deletedBy", announcement.getDeletedBy()).setParameter("deletedAt", LocalDateTime.now()).executeUpdate();
	    return announcement.getAnnouncementId();
	}
	
	@Override
	public String recoverAnnouncement(Announcements announcement) {
		getSession().createQuery("update Announcements set isDeleted = false, deletedBy = :deletedBy, deletedAt = :deletedAt where announcementId = :id").setParameter("id", announcement.getAnnouncementId()).setParameter("deletedBy", null).setParameter("deletedAt", null).executeUpdate();
	    return announcement.getAnnouncementId();
	}

	@Override
	public String permDeleteAnnouncement(Announcements announcement) {
		Announcements managed = getSession().get(Announcements.class, announcement.getAnnouncementId());
		if (managed != null) {
			getSession().remove(managed);
		} else {
			getSession().remove(announcement);
		}
		return announcement.getAnnouncementId();
	}

	@Override
	public List<Announcements> getByClassroomId(String classroomId) {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.classroom.classroomId = :classroomId and a.isDeleted = false order by a.createdAt desc", Announcements.class).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public List<Announcements> getByClassroomIdAndMembershipsId(String membershipId) {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.membership.membershipId = :membershipId and a.isDeleted = false", Announcements.class).setParameter("membershipId", membershipId).getResultList();
	}

	@Override
	public List<Announcements> getDeletedByClassroomId(String classroomId) {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.classroom.classroomId = :classroomId and a.isDeleted = true order by a.deletedAt desc", Announcements.class).setParameter("classroomId", classroomId).getResultList();
	}

	@Override
	public List<Announcements> getDeletedByClassroomIdAndMembershipsId(String membershipId) {
		return getSession().createQuery("select distinct a from Announcements a join fetch a.classroom join fetch a.membership where a.deletedBy.membershipId = :membershipId and a.isDeleted = true order by a.deletedAt desc", Announcements.class).setParameter("membershipId", membershipId).getResultList();
	}

//	@Override
//	public List<VAnnouncements> getAnnouncementsViews() {
//		return getSession().createQuery("from VAnnouncements", VAnnouncements.class).getResultList();
//	}
//
//	@Override
//	public List<VAnnouncements> getAnnouncementsViewsByClassroomId(String classroomId) {
//		return getSession().createQuery("from VAnnouncements where classroomId = :classroomId", VAnnouncements.class).setParameter("classroomId", classroomId).getResultList();
//	}
//
//	@Override
//	public List<VAnnouncements> getAnnouncementsViewsByMembershipId(String membershipId) {
//		return getSession().createQuery("from VAnnouncements where membershipId = :membershipId", VAnnouncements.class).setParameter("membershipId", membershipId).getResultList();
//	}
//
//	@Override
//	public VAnnouncements getAnnouncementViewByAnnouncementId(String announcementId) {
//		return getSession().createQuery("from VAnnouncements where announcementId = announcementId", VAnnouncements.class).setParameter("announcementId", announcementId).getSingleResult();
//	}

}