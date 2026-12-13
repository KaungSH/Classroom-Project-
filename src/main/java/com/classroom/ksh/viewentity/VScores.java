package com.classroom.ksh.viewentity;

import java.math.BigDecimal;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import org.hibernate.annotations.Immutable;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Entity
@Table(name = "v_scores")
@Immutable
@Getter
@NoArgsConstructor
@ToString
public class VScores {

    @Id
    @Column(name = "view_id")
    private String viewId;

    @Column(name = "membership_id")
    private String membershipId;

    @Column(name = "assignment_id")
    private String assignmentId;

    @Column(name = "max_score", precision = 6, scale = 2)
    private BigDecimal maxScore;

    @Column(name = "marks", precision = 6, scale = 2)
    private BigDecimal marks;
}
