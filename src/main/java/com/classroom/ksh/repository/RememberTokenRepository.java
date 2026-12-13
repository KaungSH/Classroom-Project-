package com.classroom.ksh.repository;

import java.time.LocalDateTime;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.RememberToken;

@Repository
public class RememberTokenRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(RememberToken token) {
        entityManager.persist(token);
    }

    public RememberToken findByTokenId(String tokenId) {
        return entityManager.find(RememberToken.class, tokenId);
    }

    public void delete(RememberToken token) {
        entityManager.remove(
            entityManager.contains(token)
                ? token
                : entityManager.merge(token)
        );
    }

    public void deleteByTokenId(String tokenId) {
        entityManager.createQuery(
            "DELETE FROM RememberToken r WHERE r.tokenId = :tokenId"
        )
        .setParameter("tokenId", tokenId)
        .executeUpdate();
    }

    public void deleteByUserId(String userId) {
        entityManager.createQuery(
            "DELETE FROM RememberToken r WHERE r.userId = :userId"
        )
        .setParameter("userId", userId)
        .executeUpdate();
    }

    public void deleteExpiredTokens() {
        entityManager.createQuery(
            "DELETE FROM RememberToken r WHERE r.expiresAt < :now"
        )
        .setParameter("now", LocalDateTime.now())
        .executeUpdate();
    }
}