package com.classroom.ksh.model;

import java.time.LocalDateTime;
import java.util.List;

import javax.validation.constraints.Email;

import com.classroom.ksh.enums.AdminStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class LoginModel {

	@Email
	private String email;
	
	private String userId;
	
	private String username;
	
	private String password;
	
	private String profileImgPath;
	
	private LocalDateTime createdAt;
	
	private Boolean isRemoved;
	
	private Boolean isSuspended;
	
	private AdminStatus adminStatus;
	
	private LocalDateTime suspensionEndDate;
	
	private Boolean isLightmode;
	
	private Boolean emailVerified;
	
	private String backgroundPath;
	
	private List<MembershipsModel> memberShips;
	
	
}
