package com.classroom.ksh.model;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.validation.constraints.DecimalMax;
import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Digits;
import javax.validation.constraints.Future;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;


@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class AssignmentsModel {

	private String assignmentId;
	
	@NotBlank
	@Size(max = 75)
	private String title;
	
	private String description;
	
	@NotNull
	@DecimalMin("1")
	@DecimalMax("10000")
	@Digits(integer = 4, fraction = 2)
	private BigDecimal maxScore;
	
	private LocalDateTime createdAt;
	
	@NotNull
	@Future
	@DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
	private LocalDate dueDate;
	
	private Boolean allowLateSub;
	
	private Boolean isOpen;
	
	private Boolean isDeleted;
	
	private Boolean isAdded;
	
	private LocalDateTime addedAt;
	
	private String classroomId;
	
	private String membershipId;
	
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
    
    public String getAddedAt() {
        if (addedAt == null) {
            return "";
        }

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("MMM d, yyyy 'at' h:mm a");

        return addedAt.format(formatter);
    }
    
    public LocalDateTime getAddedAt2() {
       return this.addedAt;
    }
    
    private LocalDateTime deletedAt;
    private String deletedBy;
    private String classroomName;

}
