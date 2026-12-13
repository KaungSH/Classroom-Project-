package com.classroom.ksh.service.mappers;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Assignments;
import com.classroom.ksh.entity.Attachments;
import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.entity.Comments;
import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.entity.Submissions;
import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.AssignmentsModel;
import com.classroom.ksh.repository.interfaces.AttachmentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.ClassroomsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.CommentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.SubmissionsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class AssignmentsMapper {
	private final ClassroomsRepositoryInterface classRepo;
	private final MembershipsRepositoryInterface memberRepo;
	private final UsersRepositoryInterface userRepo;
	private final CommentsRepositoryInterface commentRepo;
	private final AttachmentsRepositoryInterface attachRepo;
	private final SubmissionsRepositoryInterface subRepo;

	public Assignments toEntity(AssignmentsModel model) {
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

		List<Comments> comments = new ArrayList<>();
		List<Attachments> attachments = new ArrayList<>();
		List<Submissions> submissions = new ArrayList<>();
		if (model.getAssignmentId() != null) {
			List<Comments> loadedComments = commentRepo.getByAssignmentId(model.getAssignmentId());
			if (loadedComments != null) {
				comments = new ArrayList<>(loadedComments);
			}
			List<Attachments> loadedAttachments = attachRepo.getByAssignmentId(model.getAssignmentId());
			if (loadedAttachments != null) {
				attachments = new ArrayList<>(loadedAttachments);
			}
			List<Submissions> loadedSubmissions = subRepo.getByAssignmentId(model.getAssignmentId());
			if (loadedSubmissions != null) {
				submissions = new ArrayList<>(loadedSubmissions);
			}
		}

		Assignments entity = new Assignments();
		entity.setAssignmentId(model.getAssignmentId());
		entity.setTitle(model.getTitle());
		entity.setDescription(model.getDescription());
		entity.setMaxScore(model.getMaxScore());
		entity.setCreatedAt(model.getCreatedAt());
		entity.setDueDate(model.getDueDate());
		entity.setAllowLateSub(model.getAllowLateSub());
		entity.setIsOpen(model.getIsOpen());
		entity.setIsDeleted(model.getIsDeleted());
		entity.setIsAdded(model.getIsAdded());
		entity.setAddedAt(model.getAddedAt2());
		entity.setClassroom(classroom);
		entity.setMembership(membership);
		entity.setDeletedAt(model.getDeletedAt());
		entity.setDeletedBy(deletedBy);
		entity.setComments(comments);
		entity.setAttachments(attachments);
		entity.setSubmissions(submissions);
		return entity;
	}

	public AssignmentsModel toModel(Assignments entity) {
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

		AssignmentsModel model = new AssignmentsModel();
		model.setAssignmentId(entity.getAssignmentId());
		model.setTitle(entity.getTitle());
		model.setDescription(entity.getDescription());
		model.setMaxScore(entity.getMaxScore());
		model.setCreatedAt(entity.getCreatedAt());
		model.setDueDate(entity.getDueDate());
		model.setAllowLateSub(entity.getAllowLateSub());
		model.setIsOpen(entity.getIsOpen());
		model.setIsDeleted(entity.getIsDeleted());
		model.setIsAdded(entity.getIsAdded());
		model.setAddedAt(entity.getAddedAt());
		model.setClassroomId(classroomId);
		model.setMembershipId(membershipId);
		model.setUsername(username);
		model.setProfileImgPath(profileImgPath);
		model.setDeletedAt(entity.getDeletedAt());
		model.setDeletedBy(deletedBy);
		model.setClassroomName(classroomName);
		return model;
	}

	public List<Assignments> toEntityList(List<AssignmentsModel> models) {
		List<Assignments> result = new ArrayList<>();
		if (models == null) {
			return result;
		}
		for (AssignmentsModel model : models) {
			result.add(toEntity(model));
		}
		return result;
	}

	public List<AssignmentsModel> toModelList(List<Assignments> entities) {
		List<AssignmentsModel> result = new ArrayList<>();
		if (entities == null) {
			return result;
		}
		for (Assignments entity : entities) {
			result.add(toModel(entity));
		}
		return result;
	}
}