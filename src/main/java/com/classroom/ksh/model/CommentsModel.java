package com.classroom.ksh.model;

import java.time.LocalDateTime;

import javax.validation.constraints.NotBlank;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class CommentsModel {

    private String commentId;

    private String membershipId;

    @NotBlank
    private String content;

    private LocalDateTime createdAt;

    private LocalDateTime editedAt;

    private Boolean isPrivate;

    private String announcementId;

    private String assignmentId;

    private String parentCommentId;
}
