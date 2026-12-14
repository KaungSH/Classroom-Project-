package com.classroom.ksh.service;

import java.util.ArrayList;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Announcements;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.repository.interfaces.AnnouncementsRepositoryInterface;
import com.classroom.ksh.service.interfaces.AnnouncementsServiceInterface;
import com.classroom.ksh.service.mappers.AnnouncementsMapper;
//import com.classroom.ksh.viewentity.VAnnouncements;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class AnnouncementsService implements AnnouncementsServiceInterface {
	
	private final AnnouncementsRepositoryInterface announceRepo;
	private final AnnouncementsMapper announceMapper;

	@Override
	public String saveAnnouncement(AnnouncementsModel announcement) {
		return announceRepo.saveAnnouncement(announceMapper.toEntity(announcement));
	}

	@Override
	public List<AnnouncementsModel> getAllAllAnnouncements() {
		List<AnnouncementsModel> models = new ArrayList<AnnouncementsModel>();
		models.addAll(announceMapper.toModelList(announceRepo.getAllAnnouncements()));
		models.addAll(announceMapper.toModelList(announceRepo.getAllDeletedAnnouncements()));
		return models;
	}

	@Override
	public List<AnnouncementsModel> getAllAnnouncements() {
		return announceMapper.toModelList(announceRepo.getAllAnnouncements());
	}

	@Override
	public List<AnnouncementsModel> getAllDeletedAnnouncements() {
		return announceMapper.toModelList(announceRepo.getAllDeletedAnnouncements());
	}

	@Override
	public String updateAnnouncement(AnnouncementsModel announcement) {
		announcement.setIsDeleted(false);;
		return announceRepo.updateAnnouncement(announceMapper.toEntity(announcement));
	}

	@Override
	public AnnouncementsModel getByAnnouncementId(String announcementId) {
		Announcements entity = announceRepo.getByAnnouncementId(announcementId);
		if (entity == null) {
			 throw new ResourceNotFoundException("Announcement");
		}
		return announceMapper.toModel(entity);
	}

	@Override
	public String deleteAnnouncement(AnnouncementsModel announcement) {
		return announceRepo.deleteAnnouncement(announceMapper.toEntity(announcement));
	}
	
	@Override
	public String recoverAnnouncement(AnnouncementsModel announcement) {
		return announceRepo.recoverAnnouncement(announceMapper.toEntity(announcement));
	}

	@Override
	public String permDeleteAnnouncement(AnnouncementsModel announcement) {
		return announceRepo.permDeleteAnnouncement(announceMapper.toEntity(announcement));
	}

	@Override
	public List<AnnouncementsModel> getAllByClassroomId(String classroomId) {
		List<AnnouncementsModel> models = new ArrayList<AnnouncementsModel>();
		models.addAll(announceMapper.toModelList(announceRepo.getByClassroomId(classroomId)));
		models.addAll(announceMapper.toModelList(announceRepo.getDeletedByClassroomId(classroomId)));
		return models;
	}

	@Override
	public List<AnnouncementsModel> getAllByMemAndClassId(String membershipId) {
		List<AnnouncementsModel> models = new ArrayList<AnnouncementsModel>();
		models.addAll(announceMapper.toModelList(announceRepo.getByClassroomIdAndMembershipsId(membershipId)));
		models.addAll(announceMapper.toModelList(announceRepo.getDeletedByClassroomIdAndMembershipsId(membershipId)));
		return models;
	}

	@Override
	public List<AnnouncementsModel> getByClassroomId(String classroomId) {
		return announceMapper.toModelList(announceRepo.getByClassroomId(classroomId));
	}

	@Override
	public List<AnnouncementsModel> getByMemAndClassId(String membershipId) {
		return announceMapper.toModelList(announceRepo.getByClassroomIdAndMembershipsId(membershipId));
	}

	@Override
	public List<AnnouncementsModel> getDeletedByClassroomId(String classroomId) {
		return announceMapper.toModelList(announceRepo.getDeletedByClassroomId(classroomId));
	}

	@Override
	public List<AnnouncementsModel> getDeletedByMemAndClassId(String membershipId) {
		return announceMapper.toModelList(announceRepo.getDeletedByClassroomIdAndMembershipsId(membershipId));
	}

//	@Override
//	public List<VAnnouncements> getAnnouncementsViews() {
//		return announceRepo.getAnnouncementsViews();
//	}
//
//	@Override
//	public List<VAnnouncements> getAnnouncementsViewsByClassroomId(String classroomId) {
//		return announceRepo.getAnnouncementsViewsByClassroomId(classroomId);
//	}
//
//	@Override
//	public List<VAnnouncements> getAnnouncementsViewsByMembershipId(String membershipId) {
//		return announceRepo.getAnnouncementsViewsByMembershipId(membershipId);
//	}
//
//	@Override
//	public VAnnouncements getAnnouncementViewByAnnouncementId(String announcementId) {
//		VAnnouncements view =  announceRepo.getAnnouncementViewByAnnouncementId(announcementId);
//		if (view == null) {
//			 throw new ResourceNotFoundException("Announcement");
//		}
//		return view;
//	}

}
