package com.classroom.ksh.entity;

import java.time.LocalDateTime;
import java.util.UUID;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.PrePersist;
import javax.persistence.Table;

import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.enums.MarkVisibility;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "classrooms")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Classrooms {
	
	@Id
	@Column(name = "classroom_id", length = 50)
	private String classroomId;

	@PrePersist
	public void generateId() {
	    if (this.classroomId == null) {
	        this.classroomId = UUID.randomUUID().toString();
	    }
	}
	
	@Column(name = "name", nullable = false, length = 45)
	private String name;
	
	@Column(name = "description", columnDefinition = "TEXT")
	private String description;
	
	@Column(name = "subject", nullable = false, length = 45)
	private String subject;
	
	@Column(name = "student_code", nullable = false, length = 45)
	private String studentCode;
	
	@Column(name = "teacher_code", nullable = false, length = 45)
	private String teacherCode;
	
	@Column(name = "created_at", insertable = false, updatable = false)
	private LocalDateTime createdAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "created_by", referencedColumnName = "user_id", nullable = false)
	private Users createdBy;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "mark_visibility")
	private MarkVisibility markVisibility;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "classroom_status", insertable = false)
	private ClassroomStatus classroomStatus;
	
	@Column(name = "classroom_banner_path", length = 255)
	private String classroomBannerPath;
	
}