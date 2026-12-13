package com.classroom.ksh.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.validation.constraints.NotBlank;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class CommentListModel {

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
    
    private String username;
    
    private String profileImgPath;
    
    public String getCreatedAtFormatted() {
        if (createdAt == null) {
            return "";
        }

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("MMM d, yyyy 'at' h:mm a");

        return createdAt.format(formatter);
    }
    
    public String getEditedAtFormatted() {
        if (editedAt == null) {
            return "";
        }

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("MMM d, yyyy 'at' h:mm a");

        return editedAt.format(formatter);
    }
    
}
