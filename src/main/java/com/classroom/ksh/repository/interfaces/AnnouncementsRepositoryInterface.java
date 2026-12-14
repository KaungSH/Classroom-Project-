package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Announcements;
//import com.classroom.ksh.viewentity.VAnnouncements;

public interface AnnouncementsRepositoryInterface {
	public String saveAnnouncement(Announcements announcement);
	public List<Announcements> getAllAnnouncements();
	public List<Announcements> getAllDeletedAnnouncements();
	public String updateAnnouncement(Announcements announcement);
	public Announcements getByAnnouncementId(String announcementId);
	public String deleteAnnouncement(Announcements announcement);
	public String recoverAnnouncement(Announcements announcement);
	public String permDeleteAnnouncement(Announcements announcement);
	public List<Announcements> getByClassroomId(String classroomId);
	public List<Announcements> getByClassroomIdAndMembershipsId(String membershipId);
	public List<Announcements> getDeletedByClassroomId(String classroomId);
	public List<Announcements> getDeletedByClassroomIdAndMembershipsId(String membershipId);
//	public List<VAnnouncements> getAnnouncementsViews();
//	public List<VAnnouncements> getAnnouncementsViewsByClassroomId(String classroomId);
//	public List<VAnnouncements> getAnnouncementsViewsByMembershipId(String membershipId);
//	public VAnnouncements getAnnouncementViewByAnnouncementId(String announcementId);
}
