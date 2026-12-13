package com.classroom.ksh.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class AnnouncementsModel {

    private String announcementId;

    @NotBlank
    private String content;

    @NotBlank
    @Size(max = 75)
    private String title;

    private LocalDateTime createdAt;

    private LocalDateTime editedAt;

    private String classroomId;

    private String membershipId;

    private Boolean isDeleted;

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
    
    private LocalDateTime deletedAt;
    private String deletedBy;
    private String classroomName;
}