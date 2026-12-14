//package com.classroom.ksh.viewentity;
//
//import java.time.LocalDateTime;
//
//import javax.persistence.Column;
//import javax.persistence.Entity;
//import javax.persistence.Id;
//import javax.persistence.Table;
//
//import org.hibernate.annotations.Immutable;
//
//import lombok.Getter;
//import lombok.NoArgsConstructor;
//import lombok.ToString;
//
//@Entity
//@Table(name = "v_comments_comments")
//@Immutable
//@Getter
//@NoArgsConstructor
//@ToString
//public class VCommentsComments {
//
//    @Id
//    @Column(name = "comment_id")
//    private String commentId;
//
//    @Column(name = "membership_id")
//    private String membershipId;
//
//    @Column(name = "content", columnDefinition = "TEXT")
//    private String content;
//
//    @Column(name = "created_at")
//    private LocalDateTime createdAt;
//
//    @Column(name = "edited_at")
//    private LocalDateTime editedAt;
//
//    @Column(name = "is_private")
//    private Boolean isPrivate;
//
//    @Column(name = "parent_comment_id")
//    private String parentCommentId;
//}
