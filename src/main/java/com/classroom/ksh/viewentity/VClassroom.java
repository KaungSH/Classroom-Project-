package com.classroom.ksh.viewentity;

import java.time.LocalDateTime;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.Id;
import javax.persistence.Table;

import org.hibernate.annotations.Immutable;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.ToString;

import com.classroom.ksh.enums.AdminStatus;
import com.classroom.ksh.enums.ClassroomStatus;
import com.classroom.ksh.enums.MarkVisibility;
import com.classroom.ksh.enums.MembershipRole;
import com.classroom.ksh.enums.MembershipStatus;

@Entity
@Table(name = "v_classroom")
@Immutable
@Getter
@NoArgsConstructor
@ToString
public class VClassroom {

    @Id
    @Column(name = "view_id")
    private String viewId;

    @Column(name = "classroom_id")
    private String classroomId;

    @Column(name = "name")
    private String name;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Column(name = "subject")
    private String subject;

    @Column(name = "student_code")
    private String studentCode;

    @Column(name = "teacher_code")
    private String teacherCode;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "created_by")
    private String createdBy;

    @Enumerated(EnumType.STRING)
    @Column(name = "mark_visibility")
    private MarkVisibility markVisibility;

    @Enumerated(EnumType.STRING)
    @Column(name = "classroom_status")
    private ClassroomStatus classroomStatus;

    @Column(name = "membership_id")
    private String membershipId;

    @Enumerated(EnumType.STRING)
    @Column(name = "role")
    private MembershipRole role;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private MembershipStatus status;

    @Column(name = "user_id")
    private String userId;

    @Column(name = "username")
    private String username;

    @Column(name = "email")
    private String email;

    @Column(name = "profile_img_path")
    private String profileImgPath;

    @Column(name = "u_created_at")
    private LocalDateTime userCreatedAt;

    @Column(name = "is_removed")
    private Boolean isRemoved;

    @Enumerated(EnumType.STRING)
    @Column(name = "admin_status")
    private AdminStatus adminStatus;

    @Column(name = "suspension_end_date")
    private LocalDateTime suspensionEndDate;
}