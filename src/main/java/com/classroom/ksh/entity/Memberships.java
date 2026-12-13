package com.classroom.ksh.entity;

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

import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "memberships")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Memberships {
	
	@Id
	@Column(name = "membership_id", length = 50)
	private String membershipId;

	@PrePersist
	public void generateId() {
	    if (this.membershipId == null) {
	        this.membershipId = UUID.randomUUID().toString();
	    }
	}
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "classroom_id", referencedColumnName = "classroom_id", nullable = false)
	private Classrooms classroom;
	
	@ToString.Exclude
	@ManyToOne
	@JoinColumn(name = "user_id", referencedColumnName = "user_id", nullable = false)
	private Users user;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "role", nullable = false)
	private MembershipRole role;
	
	@Enumerated(EnumType.STRING)
	@Column(name = "status", insertable = false)
	private MembershipStatus status;
	
	@Column(name = "is_unjoined", insertable = false)
	private Boolean isUnjoined;
	
}