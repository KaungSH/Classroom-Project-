//package com.classroom.ksh.viewentity;
//
//import java.math.BigDecimal;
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
//import lombok.Getter;
//import lombok.NoArgsConstructor;
//import lombok.ToString;
//
//import com.classroom.ksh.enums.SubmissionStatus;
//
//@Entity
//@Table(name = "v_submissions")
//@Immutable
//@Getter
//@NoArgsConstructor
//@ToString
//public class VSubmissions {
//
//    @Id
//    @Column(name = "view_id")
//    private String viewId;
//
//    @Column(name = "submission_id")
//    private String submissionId;
//
//    @Column(name = "title")
//    private String title;
//
//    @Column(name = "content", columnDefinition = "TEXT")
//    private String content;
//
//    @Column(name = "marks", precision = 6, scale = 2)
//    private BigDecimal marks;
//
//    @Column(name = "is_graded")
//    private Boolean isGraded;
//
//    @Column(name = "feedback", columnDefinition = "TEXT")
//    private String feedback;
//
//    @Column(name = "submitted_at")
//    private LocalDateTime submittedAt;
//
//    @Column(name = "assignment_id")
//    private String assignmentId;
//
//    @Column(name = "membership_id")
//    private String membershipId;
//
//    @Enumerated(EnumType.STRING)
//    @Column(name = "status")
//    private SubmissionStatus status;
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
//    @Column(name = "name")
//    private String filetypeName;
//
//    @Column(name = "description", columnDefinition = "TEXT")
//    private String filetypeDescription;
//}