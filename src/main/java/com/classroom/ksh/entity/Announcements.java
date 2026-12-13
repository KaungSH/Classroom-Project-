package com.classroom.ksh.entity;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "announcements")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Announcements {

	@Id
	@Column(name = "announcement_id", length = 50)
	private String announcementId;

	@Column(name = "content", columnDefinition = "TEXT", nullable = false)
	private String content;
	
	@Column(name = "title", nullable = false, length = 75)
	private String title;
	
	@Column(name = "created_at", insertable = false, updatable = false)
	private LocalDateTime createdAt;
	
	@Column(name = "edited_at", insertable = false)
	private LocalDateTime editedAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "classroom_id", referencedColumnName = "classroom_id", nullable = false)
	private Classrooms classroom;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "membership_id", referencedColumnName = "membership_id", nullable = false)
	private Memberships membership;
	
	@Column(name = "is_deleted", insertable = false)
	private Boolean isDeleted;
	
	@Column(name = "deleted_at", insertable = false, nullable = true)
	private LocalDateTime deletedAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "deleted_by", referencedColumnName = "membership_id", nullable = true)
	private Memberships deletedBy;
	
	 @ToString.Exclude
	 @OneToMany(mappedBy = "announcement", cascade = CascadeType.REMOVE, orphanRemoval = true)
	 private List<Attachments> attachments = new ArrayList<>();

	 @ToString.Exclude
	 @OneToMany(mappedBy = "announcement", cascade = CascadeType.REMOVE, orphanRemoval = true)
	 private List<Comments> comments = new ArrayList<>();
}
