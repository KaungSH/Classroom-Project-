package com.classroom.ksh.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

import com.classroom.ksh.enums.SubmissionStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "submissions")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Submissions {
	
	@Id
	@Column(name = "submission_id", length = 50)
	private String submissionId;
	
	@Column(name = "title", nullable = false, length = 75)
	private String title;
	
	@Column(name = "content", columnDefinition = "TEXT", nullable = false)
	private String content;
	
	@Column(name = "marks", nullable = false, precision = 6, scale = 2)
	private BigDecimal marks;
	
	@Column(name = "is_graded", insertable = false)
	private Boolean isGraded;
	
	@Column(name = "feedback", columnDefinition = "TEXT", insertable = false)
	private String feedback;
	
	@Column(name = "submitted_at", insertable = false, updatable = false)
	private LocalDateTime submittedAt;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "assignment_id", referencedColumnName = "assignment_id", nullable = false)
	private Assignments assignment;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "membership_id", referencedColumnName = "membership_id", nullable = false)
	private Memberships membership;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "graded_by", referencedColumnName = "membership_id")
	private Memberships gradedBy;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "status")
	private SubmissionStatus status;

}
