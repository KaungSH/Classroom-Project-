package com.classroom.ksh.repository;

import java.time.LocalDateTime;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.LockModeType;
import javax.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Otp;
import com.classroom.ksh.enums.OtpPurpose;
import com.classroom.ksh.repository.interfaces.OtpRepositoryInterface;

@Repository
public class OtpRepository implements OtpRepositoryInterface {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public void save(Otp otp) {
        entityManager.persist(otp);
        entityManager.flush();
    }

    @Override
    public List<Otp> findActiveForUpdate(String userId, OtpPurpose purpose) {
        return entityManager.createQuery("SELECT o FROM Otp o WHERE o.user.userId = :userId AND o.purpose = :purpose AND o.consumedAt IS NULL ORDER BY o.createdAt DESC",Otp.class).setParameter("userId", userId).setParameter("purpose", purpose).setLockMode(LockModeType.PESSIMISTIC_WRITE).getResultList();
    }

    @Override
    public long countRequests(String userId, OtpPurpose purpose, LocalDateTime after) {
        return entityManager.createQuery("SELECT COUNT(o) FROM Otp o WHERE o.user.userId = :userId AND o.purpose = :purpose AND o.createdAt > :after",Long.class).setParameter("userId", userId).setParameter("purpose", purpose).setParameter("after", after).getSingleResult();
    }
}