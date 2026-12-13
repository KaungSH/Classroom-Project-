package com.classroom.ksh.model;

import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class AttachmentsModel {

    private String attachmentId;
    
	private String filename;
	
	private String filepath;

    private LocalDateTime uploadedAt;

    private String announcementId;

    private String submissionId;

    private String assignmentId;
}
