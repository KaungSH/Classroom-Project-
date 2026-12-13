package com.classroom.ksh.service.mappers;

import java.util.List;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.UsersModel;
import com.classroom.ksh.model.UsersSettingsModel;

@Component
public class UsersMapper{
	
	public Users toEntity(UsersModel model) {
		if(model == null) {
			return null;
		}
	    return new Users(model.getUserId(), model.getUsername(), model.getEmail(), model.getPassword(), model.getProfileImgPath(), model.getCreatedAt(), model.getIsRemoved(), model.getIsSuspended(), model.getAdminStatus(), model.getSuspensionEndDate(), model.getIsLightmode(), model.getEmailVerified(), model.getBackgroundPath());
	}
	
	public UsersModel toModel(Users entity) {
		if(entity == null) {
			return null; 
		}
		return new UsersModel(entity.getUserId(), entity.getUsername(), entity.getEmail(), entity.getPassword(), entity.getProfileImgPath(), entity.getCreatedAt(), entity.getIsRemoved(), entity.getIsSuspended(), entity.getAdminStatus(), entity.getSuspensionEndDate(), entity.getIsLightmode(), entity.getEmailVerified(), entity.getBackgroundPath());
	}
	
	public List<Users> toEntityList(List<UsersModel> models) {
		return models.stream().map(this::toEntity).toList();
	}
	
	public List<UsersModel> toModelList(List<Users> entities) {
		return entities.stream().map(this::toModel).toList();
	}
	
	public UsersSettingsModel toSettings(Users entity) {
		if(entity == null) {
			return null; 
		}
		return new UsersSettingsModel(entity.getUserId(), entity.getUsername(), entity.getProfileImgPath(), entity.getIsLightmode(), entity.getBackgroundPath());
	}
	
	public Users fromSettings(UsersSettingsModel model) {
		if(model == null) {
			return null;
		}
		Users entity = new Users();
		entity.setUserId(model.getUserId());
		entity.setBackgroundPath(model.getBackgroundPath());
		entity.setProfileImgPath(model.getProfileImgPath());
		entity.setUsername(model.getUsername());
		entity.setUsername(model.getUsername());
		return entity;
	}
	

}
