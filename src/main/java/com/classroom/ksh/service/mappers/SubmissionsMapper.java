package com.classroom.ksh.service.mappers;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Assignments;
import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.entity.Submissions;
import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.SubmissionStatus;
import com.classroom.ksh.model.SubmissionsModel;
import com.classroom.ksh.repository.interfaces.AssignmentsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.MembershipsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class SubmissionsMapper {
	private final AssignmentsRepositoryInterface assignRepo;
	private final MembershipsRepositoryInterface memberRepo;
	private final UsersRepositoryInterface userRepo;
	
	public Submissions toEntity(SubmissionsModel model) {
		if (model == null) {
			return null;
		}

		Assignments assignment = hasText(model.getAssignmentId())
				? assignRepo.getByAssignmentId(model.getAssignmentId())
				: null;
		Memberships membership = hasText(model.getMembershipId())
				? memberRepo.getByMembershipId(model.getMembershipId())
				: null;
		Memberships gradedBy = hasText(model.getGradedBy())
				? memberRepo.getByMembershipId(model.getGradedBy())
				: null;

		BigDecimal marks = model.getMarks() != null ? model.getMarks() : BigDecimal.ZERO;
		Boolean isGraded = model.getIsGraded() != null ? model.getIsGraded() : Boolean.FALSE;
		SubmissionStatus status = model.getStatus() != null
				? model.getStatus()
				: SubmissionStatus.SUBMITTED;

		return new Submissions(
				model.getSubmissionId(),
				model.getTitle(),
				model.getContent(),
				marks,
				isGraded,
				model.getFeedback(),
				model.getSubmittedAt(),
				assignment,
				membership,
				gradedBy,
				status
		);
	}

	public SubmissionsModel toModel(Submissions entity) {
		if (entity == null) {
			return null;
		}

		String assignmentId = entity.getAssignment() != null ? entity.getAssignment().getAssignmentId() : null;
		BigDecimal maxScore = entity.getAssignment() != null ? entity.getAssignment().getMaxScore() : null;

		String membershipId = entity.getMembership() != null ? entity.getMembership().getMembershipId() : null;
		Users student = (entity.getMembership() != null && entity.getMembership().getUser() != null && hasText(entity.getMembership().getUser().getUserId()))
				? userRepo.getByUserId(entity.getMembership().getUser().getUserId())
				: null;
		String studentUsername = student != null ? student.getUsername() : null;
		String studentProfileImg = student != null ? student.getProfileImgPath() : null;

		String gradedById = entity.getGradedBy() != null ? entity.getGradedBy().getMembershipId() : null;
		Users grader = (entity.getGradedBy() != null && entity.getGradedBy().getUser() != null && hasText(entity.getGradedBy().getUser().getUserId()))
				? userRepo.getByUserId(entity.getGradedBy().getUser().getUserId())
				: null;
		String graderUsername = grader != null ? grader.getUsername() : null;
		String graderProfileImg = grader != null ? grader.getProfileImgPath() : null;
		
		Boolean isGraded = entity.getIsGraded() != null ? entity.getIsGraded() : false;
		
		
		return new SubmissionsModel(
				entity.getSubmissionId(),
				entity.getTitle(),
				entity.getContent(),
				entity.getMarks(),
				isGraded,
				entity.getFeedback(),
				entity.getSubmittedAt(),
				assignmentId,
				maxScore,
				membershipId,
				entity.getStatus(),
				studentUsername,
				studentProfileImg,
				gradedById,
				graderUsername,
				graderProfileImg
		);
	}

	private boolean hasText(String value) {
		return value != null && !value.trim().isEmpty();
	}
	
	public List<Submissions> toEntityList(List<SubmissionsModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<SubmissionsModel> toModelList(List<Submissions> entities) {
		return entities.stream().map(this::toModel).toList();
	}
}
