package com.classroom.ksh.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

import com.classroom.ksh.enums.SubmissionStatus;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class SubmissionsModel {
	
	private String submissionId;

	@NotBlank
	@Size(max = 75)
	private String title;
	
	@NotBlank
	private String content;
	
	private BigDecimal marks;
	
	private Boolean isGraded;
	
	private String feedback;
	
	private LocalDateTime submittedAt;
	
	private String assignmentId;
	
	private BigDecimal maxScore;
	
	private String membershipId;
	
	private SubmissionStatus status;
	
	private String username;
	
	private String profileImgPath;
	
	private String gradedBy;
	
	private String gradedByUsername;
	
	private String gradedByProfileImgPath;
	
	public String getSubmittedAtFormatted() {
        if (submittedAt == null) {
            return "";
        }

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("MMM d, yyyy 'at' h:mm a");

        return submittedAt.format(formatter);
    }

}
