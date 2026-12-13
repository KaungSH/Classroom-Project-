package com.classroom.ksh.model;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter @Setter @ToString
@AllArgsConstructor @NoArgsConstructor
public class TotalScoresOnlyModel {
    private String membershipId;
    private BigDecimal totalMaxScore;
    private BigDecimal totalMarks;
}