package com.classroom.ksh.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.LocalDateTime;
import java.util.List;

import javax.mail.MessagingException;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.classroom.ksh.entity.Otp;
import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.OtpPurpose;
import com.classroom.ksh.repository.interfaces.OtpRepositoryInterface;
import com.classroom.ksh.service.utils.OtpUtil;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class OtpService {

    private static final int OTP_EXPIRY_MINUTES = 10;
    private static final int MAX_ATTEMPTS = 5;
    private static final int MAX_REQUESTS_PER_HOUR = 3;
    private static final int RESEND_COOLDOWN_SECONDS = 60;

    private final OtpRepositoryInterface otpDAO;
    private final EmailService emailService;

    @Transactional
    public void generateAndSendOtp(Users user, OtpPurpose purpose)throws MessagingException {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime oneHourAgo = now.minusHours(1);

        // Check hourly request limit.
        long requestCount = otpDAO.countRequests(user.getUserId(), purpose, oneHourAgo);

        if (requestCount >= MAX_REQUESTS_PER_HOUR) {
        	throw new IllegalStateException("Too many OTP requests. Please try again later.");
        }

        // Find and lock active OTPs.
        List<Otp> activeOtps = otpDAO.findActiveForUpdate(
            user.getUserId(), purpose
        );

        // Check resend cooldown.
        if (!activeOtps.isEmpty()) {
            Otp latestOtp = activeOtps.get(0);
            if (latestOtp.getCreatedAt().plusSeconds(RESEND_COOLDOWN_SECONDS).isAfter(now)) {
                throw new IllegalStateException("Please wait before requesting another OTP.");
            }
        }

        // Invalidate previous active OTPs.
        for (Otp oldOtp : activeOtps) {
            oldOtp.setConsumedAt(now);
        }

        // Generate a new OTP.
        String otpCode = OtpUtil.generateOtp();

        Otp otp = new Otp();

        otp.setUser(user);
        otp.setPurpose(purpose);
        otp.setOtpHash(OtpUtil.hashOtp(otpCode));
        otp.setCreatedAt(now);
        otp.setExpiresAt(now.plusMinutes(OTP_EXPIRY_MINUTES));
        otp.setAttempts(0);

        // Save the OTP.
        otpDAO.save(otp);

        // Send the actual code, never its hash.
        emailService.sendOtpEmail(user.getEmail(), otpCode, purpose);
    }
    
    @Transactional
    public boolean verifyOtp(Users user, OtpPurpose purpose, String submittedOtp) {

        LocalDateTime now = LocalDateTime.now();

        // Reject empty input.
        if (submittedOtp == null || submittedOtp.isBlank()) {
            return false;
        }

        // Find and lock the active OTP.
        List<Otp> activeOtps = otpDAO.findActiveForUpdate(user.getUserId(), purpose);

        // No active OTP exists.
        if (activeOtps.isEmpty()) {
            return false;
        }

        // Get the latest OTP.
        Otp otp = activeOtps.get(0);

        // Check expiration.
        if (!otp.getExpiresAt().isAfter(now)) {
            otp.setConsumedAt(now);
            return false;
        }

        // Check maximum attempts.
        if (otp.getAttempts() >= MAX_ATTEMPTS) {
            otp.setConsumedAt(now);
            return false;
        }

        // Hash the submitted OTP.
        String submittedHash = OtpUtil.hashOtp(submittedOtp);

        // Compare the submitted hash with the stored hash.
        boolean isValid = MessageDigest.isEqual(submittedHash.getBytes(StandardCharsets.UTF_8), otp.getOtpHash().getBytes(StandardCharsets.UTF_8));

        if (!isValid) {
            // Increase the failed attempt counter.
            otp.setAttempts(otp.getAttempts() + 1);
            // Invalidate OTP after reaching the maximum attempts.
            if (otp.getAttempts() >= MAX_ATTEMPTS) {
                otp.setConsumedAt(now);
            }
            return false;
        }

        // OTP is correct. Consume it so it cannot be reused.
        otp.setConsumedAt(now);

        return true;
    }
}
