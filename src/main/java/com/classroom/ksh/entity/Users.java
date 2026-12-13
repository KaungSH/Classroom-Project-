package com.classroom.ksh.entity;

import java.time.LocalDateTime;
import java.util.UUID;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.Id;
import javax.persistence.PrePersist;
import javax.persistence.Table;

import com.classroom.ksh.enums.AdminStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "users")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Users {
	
	@Id
	@Column(name = "user_id", length = 50)
	private String userId;

	@PrePersist
	public void generateId() {
	    if (this.userId == null) {
	        this.userId = UUID.randomUUID().toString();
	    }
	}
	
	@Column(name = "username", nullable = false, length = 50)
	private String username;
	
	@Column(name = "email", nullable = false, unique = true, length = 255, updatable = false)
	private String email;
	
	@Column(name = "password", nullable = false, length = 125)
	private String password;
	
	@Column(name = "profile_img_path", length = 255)
	private String profileImgPath;
	
	@Column(name = "created_at", insertable = false, updatable = false)
	private LocalDateTime createdAt;
	
	@Column(name = "is_removed", insertable = false)
	private Boolean isRemoved;
	
	@Column(name = "is_suspended", insertable = false)
	private Boolean isSuspended;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "admin_status", insertable = false)
	private AdminStatus adminStatus;
	
	@Column(name = "suspension_end_date")
	private LocalDateTime suspensionEndDate;
	
	@Column(name = "is_lightmode", insertable = false)
	private Boolean isLightmode;
	
	@Column(name = "email_verified", nullable = false)
	private Boolean emailVerified = false;
	
	@Column(name = "background_path", length = 255)
	private String backgroundPath;
	
}