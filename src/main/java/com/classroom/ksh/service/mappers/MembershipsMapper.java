package com.classroom.ksh.service.mappers;

import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Memberships;
import com.classroom.ksh.model.MembershipsModel;
import com.classroom.ksh.repository.interfaces.ClassroomsRepositoryInterface;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class MembershipsMapper {
	
	private final UsersRepositoryInterface userRepo;
	private final ClassroomsRepositoryInterface classRepo;
	
	public Memberships toEntity(MembershipsModel model) {
		if(model == null) {
			return null;
		}
		return new Memberships(model.getMembershipId(), classRepo.getByClassroomId(model.getClassroomId()), userRepo.getByUserId(model.getUserId()), model.getRole(), model.getStatus(), model.getIsUnjoined());
	}
	
	public MembershipsModel toModel(Memberships entity) {
		if(entity == null) {
			return null; 
		}
		return new MembershipsModel(entity.getMembershipId(), entity.getClassroom().getClassroomId(), entity.getUser().getUserId(), entity.getRole(), entity.getStatus(), entity.getIsUnjoined());
	}
	
	public List<Memberships> toEntityList(List<MembershipsModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<MembershipsModel> toModelList(List<Memberships> entities) {
		return entities.stream().map(this::toModel).toList();
	}
	
}
