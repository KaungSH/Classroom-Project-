package com.classroom.ksh.repository;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.ParameterMode;
import javax.persistence.PersistenceContext;
import javax.persistence.StoredProcedureQuery;

import org.springframework.stereotype.Repository;

import com.classroom.ksh.model.ScoresModel;

@Repository
public class ScoresRepository {

    @PersistenceContext
    private EntityManager entityManager;

    @SuppressWarnings("unchecked")
	public List<ScoresModel> getClassroomScores(String classroomId) {

        StoredProcedureQuery query = entityManager.createStoredProcedureQuery("score_procedure");
        query.registerStoredProcedureParameter("p_classroom_id", String.class, ParameterMode.IN);
        query.setParameter("p_classroom_id", classroomId);
        List<Object[]> results = query.getResultList();
        List<ScoresModel> scores = new ArrayList<>();
        
        for (Object[] row : results) {
            scores.add(new ScoresModel((String) row[0], new BigDecimal(row[1].toString()), new BigDecimal(row[2].toString()), new BigDecimal(row[3].toString())));
        }
        return scores;
    }
}