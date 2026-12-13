package com.classroom.ksh.service.mappers;

import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Classrooms;
import com.classroom.ksh.model.ClassroomsModel;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class ClassroomsMapper {
	
	private final UsersRepositoryInterface usersRepo;
	
	public Classrooms toEntity(ClassroomsModel model) {
		if(model == null) {
			return null;
		}
		return new Classrooms(model.getClassroomId(), model.getName(), model.getDescription(), model.getSubject(), model.getStudentCode(), model.getTeacherCode(), model.getCreatedAt(), usersRepo.getByUserId(model.getCreatedBy()), model.getMarkVisibility(), model.getClassroomStatus(), model.getClassroomBannerPath());
	}
	
	public ClassroomsModel toModel(Classrooms entity) {
		if(entity == null) {
			return null; 
		}
		return new ClassroomsModel(entity.getClassroomId(), entity.getName(), entity.getDescription(), entity.getSubject(), entity.getStudentCode(), entity.getTeacherCode(), entity.getCreatedAt(), entity.getCreatedBy().getUserId(), entity.getMarkVisibility(), entity.getClassroomStatus(), entity.getClassroomBannerPath());
	}
	
	public List<Classrooms> toEntityList(List<ClassroomsModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<ClassroomsModel> toModelsList(List<Classrooms> entities) {
		return entities.stream().map(this::toModel).toList();
	}

}
