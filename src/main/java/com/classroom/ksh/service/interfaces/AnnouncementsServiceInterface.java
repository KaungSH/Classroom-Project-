package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.model.AnnouncementsModel;
//import com.classroom.ksh.viewentity.VAnnouncements;

public interface AnnouncementsServiceInterface {
	public String saveAnnouncement(AnnouncementsModel announcement);
	public List<AnnouncementsModel> getAllAllAnnouncements();
	public List<AnnouncementsModel> getAllAnnouncements();
	public List<AnnouncementsModel> getAllDeletedAnnouncements();
	public String updateAnnouncement(AnnouncementsModel announcement);
	public AnnouncementsModel getByAnnouncementId(String announcementId);
	public String deleteAnnouncement(AnnouncementsModel announcement);
	public String recoverAnnouncement(AnnouncementsModel announcement);
	public String permDeleteAnnouncement(AnnouncementsModel announcement);
	public List<AnnouncementsModel> getAllByClassroomId(String classroomId);
	public List<AnnouncementsModel> getAllByMemAndClassId(String membershipId);
	public List<AnnouncementsModel> getByClassroomId(String classroomId);
	public List<AnnouncementsModel> getByMemAndClassId(String membershipId);
	public List<AnnouncementsModel> getDeletedByClassroomId(String classroomId);
	public List<AnnouncementsModel> getDeletedByMemAndClassId(String membershipId);
//	public List<VAnnouncements> getAnnouncementsViews();
//	public List<VAnnouncements> getAnnouncementsViewsByClassroomId(String classroomId);
//	public List<VAnnouncements> getAnnouncementsViewsByMembershipId(String membershipId);
//	public VAnnouncements getAnnouncementViewByAnnouncementId(String announcementId);

}
