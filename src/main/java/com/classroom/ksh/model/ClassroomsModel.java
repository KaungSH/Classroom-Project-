package com.classroom.ksh.model;

import java.time.LocalDateTime;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.enums.MarkVisibility;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class ClassroomsModel {

	private String classroomId;
	
	@NotBlank
	@Size(max = 45)
	private String name;
	
	private String description;
	
	@NotBlank
	@Size(max = 45)
	private String subject;
	
	private String studentCode;
	
	private String teacherCode;
	
	private LocalDateTime createdAt;
	
	private String createdBy;
	
	private MarkVisibility markVisibility;
	
	private ClassroomStatus classroomStatus;
	
	private String classroomBannerPath;
	
}