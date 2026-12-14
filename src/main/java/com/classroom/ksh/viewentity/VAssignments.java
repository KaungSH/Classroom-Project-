//package com.classroom.ksh.viewentity;
//
//import java.math.BigDecimal;
//import java.time.LocalDate;
//import java.time.LocalDateTime;
//
//import javax.persistence.Column;
//import javax.persistence.Entity;
//import javax.persistence.EnumType;
//import javax.persistence.Enumerated;
//import javax.persistence.Id;
//import javax.persistence.Table;
//
//import org.hibernate.annotations.Immutable;
//
//import com.classroom.ksh.enums.MembershipRole;
//import com.classroom.ksh.enums.MembershipStatus;
//
//import lombok.Getter;
//import lombok.NoArgsConstructor;
//import lombok.ToString;
//
//@Entity
//@Table(name = "v_assignments")
//@Immutable
//@Getter
//@NoArgsConstructor
//@ToString
//public class VAssignments {
//
//    @Id
//    @Column(name = "view_id")
//    private String viewId;
//
//    @Column(name = "assignment_id")
//    private String assignmentId;
//
//    @Column(name = "title")
//    private String title;
//
//    @Column(name = "description", columnDefinition = "TEXT")
//    private String description;
//
//    @Column(name = "max_score", precision = 6, scale = 2)
//    private BigDecimal maxScore;
//
//    @Column(name = "created_at")
//    private LocalDateTime createdAt;
//
//    @Column(name = "due_date")
//    private LocalDate dueDate;
//
//    @Column(name = "allow_late_sub")
//    private Boolean allowLateSub;
//
//    @Column(name = "is_open")
//    private Boolean isOpen;
//
//    @Column(name = "is_deleted")
//    private Boolean isDeleted;
//
//    @Column(name = "is_added")
//    private Boolean isAdded;
//
//    @Column(name = "added_at")
//    private LocalDateTime addedAt;
//
//    @Column(name = "classroom_id")
//    private String classroomId;
//
//    @Column(name = "membership_id")
//    private String membershipId;
//
//    @Column(name = "attachment_id")
//    private String attachmentId;
//
//    @Column(name = "filepath")
//    private String filepath;
//
//    @Column(name = "filetype_id")
//    private String filetypeId;
//
//    @Column(name = "uploaded_at")
//    private LocalDateTime uploadedAt;
//
//    @Column(name = "user_id")
//    private String userId;
//
//    @Enumerated(EnumType.STRING)
//    @Column(name = "role")
//    private MembershipRole role;
//
//    @Enumerated(EnumType.STRING)
//    @Column(name = "status")
//    private MembershipStatus status;
//
//    @Column(name = "name")
//    private String filetypeName;
//
//    @Column(name = "filetype_description", columnDefinition = "TEXT")
//    private String filetypeDescription;
//}
