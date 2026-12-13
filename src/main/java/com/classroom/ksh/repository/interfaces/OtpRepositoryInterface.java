package com.classroom.ksh.repository.interfaces;

import java.time.LocalDateTime;
import java.util.List;

import com.classroom.ksh.entity.Otp;
import com.classroom.ksh.enums.OtpPurpose;

public interface OtpRepositoryInterface {

    public void save(Otp otp);
    public List<Otp> findActiveForUpdate(String userId, OtpPurpose purpose);
    public long countRequests(String userId, OtpPurpose purpose, LocalDateTime after);
}
