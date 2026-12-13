package com.classroom.ksh.service.mappers;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Announcements;
import com.classroom.ksh.entity.Attachments;
import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.entity.Comments;
import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.AnnouncementsModel;
import com.classroom.ksh.repository.interfaces.AttachmentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.ClassroomsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.CommentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class AnnouncementsMapper {
	private final ClassroomsRepositoryInterface classRepo;
	private final MembershipsRepositoryInterface memberRepo;
	private final UsersRepositoryInterface userRepo;
	private final CommentsRepositoryInterface commentRepo;
	private final AttachmentsRepositoryInterface attachRepo;

	public Announcements toEntity(AnnouncementsModel model) {
		if (model == null) {
			return null;
		}

		Classrooms classroom = null;
		if (model.getClassroomId() != null) {
			classroom = classRepo.getByClassroomId(model.getClassroomId());
			if (classroom == null) {
				classroom = classRepo.getArchivedByClassroomId(model.getClassroomId());
			}
		}

		Memberships membership = null;
		if (model.getMembershipId() != null) {
			membership = memberRepo.getByMembershipId(model.getMembershipId());
		}

		Memberships deletedBy = null;
		if (model.getDeletedBy() != null) {
			deletedBy = memberRepo.getByMembershipId(model.getDeletedBy());
		}

		List<Attachments> attachments = new ArrayList<>();
		List<Comments> comments = new ArrayList<>();
		if (model.getAnnouncementId() != null) {
			List<Attachments> loadedAttachments = attachRepo.getByAnnouncementId(model.getAnnouncementId());
			if (loadedAttachments != null) {
				attachments = new ArrayList<>(loadedAttachments);
			}
			List<Comments> loadedComments = commentRepo.getByAnnouncementId(model.getAnnouncementId());
			if (loadedComments != null) {
				comments = new ArrayList<>(loadedComments);
			}
		}

		Announcements entity = new Announcements();
		entity.setAnnouncementId(model.getAnnouncementId());
		entity.setContent(model.getContent());
		entity.setTitle(model.getTitle());
		entity.setCreatedAt(model.getCreatedAt());
		entity.setEditedAt(model.getEditedAt());
		entity.setClassroom(classroom);
		entity.setMembership(membership);
		entity.setIsDeleted(model.getIsDeleted());
		entity.setDeletedAt(model.getDeletedAt());
		entity.setDeletedBy(deletedBy);
		entity.setAttachments(attachments);
		entity.setComments(comments);
		return entity;
	}

	public AnnouncementsModel toModel(Announcements entity) {
		if (entity == null) {
			return null;
		}

		String classroomId = (entity.getClassroom() != null) ? entity.getClassroom().getClassroomId() : null;
		
		String classroomName  = (entity.getClassroom() != null) ? entity.getClassroom().getName() : null;

		String membershipId = null;
		String username = null;
		String profileImgPath = null;

		if (entity.getMembership() != null) {
			membershipId = entity.getMembership().getMembershipId();
			if (entity.getMembership().getUser() != null) {
				Users user = userRepo.getByUserId(entity.getMembership().getUser().getUserId());
				if (user != null) {
					username = user.getUsername();
					profileImgPath = user.getProfileImgPath();
				}
			}
		}

		String deletedBy = (entity.getDeletedBy() != null)
				? entity.getDeletedBy().getMembershipId()
				: null;

		AnnouncementsModel model = new AnnouncementsModel();
		model.setAnnouncementId(entity.getAnnouncementId());
		model.setContent(entity.getContent());
		model.setTitle(entity.getTitle());
		model.setCreatedAt(entity.getCreatedAt());
		model.setEditedAt(entity.getEditedAt());
		model.setClassroomId(classroomId);
		model.setMembershipId(membershipId);
		model.setIsDeleted(entity.getIsDeleted());
		model.setUsername(username);
		model.setProfileImgPath(profileImgPath);
		model.setDeletedAt(entity.getDeletedAt());
		model.setDeletedBy(deletedBy);
		model.setClassroomName(classroomName);
		return model;
	}

	public List<Announcements> toEntityList(List<AnnouncementsModel> models) {
		List<Announcements> result = new ArrayList<>();
		if (models == null) {
			return result;
		}
		for (AnnouncementsModel model : models) {
			result.add(toEntity(model));
		}
		return result;
	}

	public List<AnnouncementsModel> toModelList(List<Announcements> entities) {
		List<AnnouncementsModel> result = new ArrayList<>();
		if (entities == null) {
			return result;
		}
		for (Announcements entity : entities) {
			result.add(toModel(entity));
		}
		return result;
	}
}