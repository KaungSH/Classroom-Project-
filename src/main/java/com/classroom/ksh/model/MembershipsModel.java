package com.classroom.ksh.model;

import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class MembershipsModel {
	
	private String membershipId;

	private String classroomId;
	
	private String userId;
	
	private MembershipRole role;
	
	private MembershipStatus status;
	
	private Boolean isUnjoined;
	
}