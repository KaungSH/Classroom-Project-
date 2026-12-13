package com.classroom.ksh.service.mappers;

import org.springframework.stereotype.Component;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.service.interfaces.MembershipsServiceInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Component
public class LoginMapper {
	private final MembershipsServiceInterface memberService;
	
	public Users toUser(LoginModel model) {
		if(model == null) {
			return null;
		}
		return new Users(model.getUserId(), model.getUsername(), model.getEmail(), model.getPassword(), model.getProfileImgPath(), model.getCreatedAt(), model.getIsRemoved(), model.getIsSuspended(), model.getAdminStatus(), model.getSuspensionEndDate(), model.getIsLightmode(), model.getEmailVerified(), model.getBackgroundPath());
	}
	
	public LoginModel toLogin(Users entity) {
		if(entity == null) {
			return null; 
		}
		return new LoginModel(entity.getEmail(), entity.getUserId(), entity.getUsername(), entity.getPassword(), entity.getProfileImgPath(), entity.getCreatedAt(), entity.getIsRemoved(), entity.getIsSuspended(), entity.getAdminStatus(), entity.getSuspensionEndDate(), entity.getIsLightmode(), entity.getEmailVerified(), entity.getBackgroundPath(), memberService.getByUserId(entity.getUserId()));
	}

}
