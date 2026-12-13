package com.classroom.ksh.model;

import java.time.LocalDateTime;

import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

import com.classroom.ksh.enums.AdminStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class UsersModel {
	
	private String userId;

	@NotBlank
	@Size(max = 50)
	private String username;
	
	@NotBlank
	@Email
	@Size(max = 255)
	private String email;
	
	@NotBlank
	@Size(min = 8, max = 25)
	@Pattern(regexp = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!_]).*$")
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
	
}