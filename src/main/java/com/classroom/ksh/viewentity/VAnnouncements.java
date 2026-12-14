//package com.classroom.ksh.viewentity;
//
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
//@Table(name = "v_announcements")
//@Immutable
//@Getter
//@NoArgsConstructor
//@ToString
//public class VAnnouncements {
//
//    @Id
//    @Column(name = "view_id")
//    private String viewId;
//
//    @Column(name = "announcement_id")
//    private String announcementId;
//
//    @Column(name = "content", columnDefinition = "TEXT")
//    private String content;
//
//    @Column(name = "title")
//    private String title;
//
//    @Column(name = "created_at")
//    private LocalDateTime createdAt;
//
//    @Column(name = "edited_at")
//    private LocalDateTime editedAt;
//
//    @Column(name = "classroom_id")
//    private String classroomId;
//
//    @Column(name = "membership_id")
//    private String membershipId;
//
//    @Column(name = "is_deleted")
//    private Boolean isDeleted;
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
//    @Column(name = "description", columnDefinition = "TEXT")
//    private String filetypeDescription;
//}
