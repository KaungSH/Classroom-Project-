package com.classroom.ksh.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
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
@Table(name = "assignments")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Assignments {

	@Id
	@Column(name = "assignment_id", length = 50)
	private String assignmentId;
	
	@Column(name = "title", nullable = false, length = 75)
	private String title;
	
	@Column(name = "description", columnDefinition = "TEXT")
	private String description;
	
	@Column(name = "max_score", nullable = false, precision = 6, scale = 2)
	private BigDecimal maxScore;
	
	@Column(name = "created_at", insertable = false, updatable = false)
	private LocalDateTime createdAt;
	
	@Column(name = "due_date", nullable = false)
	private LocalDate dueDate;
	
	@Column(name = "allow_late_sub", nullable = false)
	private Boolean allowLateSub;
	
	@Column(name = "is_open", insertable = false)
	private Boolean isOpen;
	
	@Column(name = "is_deleted", insertable = false)
	private Boolean isDeleted;
	
	@Column(name = "is_added", insertable = false)
	private Boolean isAdded;
	
	@Column(name = "added_at", insertable = false)
	private LocalDateTime addedAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "classroom_id", referencedColumnName = "classroom_id", nullable = false)
	private Classrooms classroom;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "membership_id", referencedColumnName = "membership_id", nullable = false)
	private Memberships membership;
	
	@Column(name = "deleted_at", insertable = false, nullable = true)
	private LocalDateTime deletedAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "deleted_by", referencedColumnName = "membership_id", nullable = true)
	private Memberships deletedBy;
	
	@ToString.Exclude
	@OneToMany(mappedBy = "assignment", cascade = CascadeType.REMOVE, orphanRemoval = true)
	private List<Submissions> submissions = new ArrayList<>();
	
	@ToString.Exclude
	@OneToMany(mappedBy = "assignment", cascade = CascadeType.REMOVE, orphanRemoval = true)
	private List<Attachments> attachments = new ArrayList<>();

	@ToString.Exclude
	@OneToMany(mappedBy = "assignment", cascade = CascadeType.REMOVE, orphanRemoval = true)
	private List<Comments> comments = new ArrayList<>();
	
}
