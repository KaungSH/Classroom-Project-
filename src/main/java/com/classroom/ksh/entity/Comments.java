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
@Table(name = "comments")
@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class Comments {

    @Id
    @Column(name = "comment_id", length = 50)
    private String commentId;

    @PrePersist
    public void generateId() {
        if (this.commentId == null) {
            this.commentId = UUID.randomUUID().toString();
        }
    }

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "membership_id", referencedColumnName = "membership_id", nullable = false)
    private Memberships membership;

    @Column(name = "content", columnDefinition = "TEXT", nullable = false)
    private String content;

    @Column(name = "created_at", insertable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "edited_at", insertable = false)
    private LocalDateTime editedAt;

    @Column(name = "is_private")
    private Boolean isPrivate;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "announcement_id", referencedColumnName = "announcement_id")
    private Announcements announcement;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "assignment_id", referencedColumnName = "assignment_id")
    private Assignments assignment;

    @ToString.Exclude
    @ManyToOne
    @JoinColumn(name = "parent_comment_id", referencedColumnName = "comment_id")
    private Comments parentComment;
}
