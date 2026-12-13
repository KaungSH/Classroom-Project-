package com.classroom.ksh.model;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class UsersSettingsModel {
	
	private String userId;

	@NotBlank
	@Size(max = 50)
	private String username;
	
	private String profileImgPath;
	
	private Boolean isLightmode;
	
	private String backgroundPath;

}
