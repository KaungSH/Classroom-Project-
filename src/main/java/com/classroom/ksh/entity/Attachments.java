package com.classroom.ksh.entity;

import java.time.LocalDateTime;
import java.util.UUID;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.PrePersist;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "attachments")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Attachments {

    @Id
    @Column(name = "attachment_id", length = 50)
    private String attachmentId;

    @PrePersist
    public void generateId() {
        if (this.attachmentId == null) {
            this.attachmentId = UUID.randomUUID().toString();
        }
    }
    
    @Column(name = "filepath", length = 255, nullable = false)
	private String filepath;
    
    @Column(name = "filename", length = 255, nullable = false)
	private String filename;

    @Column(name = "uploaded_at", insertable = false, updatable = false)
    private LocalDateTime uploadedAt;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "announcement_id", referencedColumnName = "announcement_id")
    private Announcements announcement;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "submission_id", referencedColumnName = "submission_id")
    private Submissions submission;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "assignment_id", referencedColumnName = "assignment_id")
    private Assignments assignment;
}
