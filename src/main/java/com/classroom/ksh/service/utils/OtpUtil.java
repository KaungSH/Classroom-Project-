package com.classroom.ksh.service.utils;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.HexFormat;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class OtpUtil {

    private static final SecureRandom RANDOM = new SecureRandom();

    // Load this from an environment variable in production.
    private static final String SECRET =
            System.getenv("OTP_HMAC_SECRET");

    public static String generateOtp() {
        int number = RANDOM.nextInt(1_000_000);
        return String.format("%06d", number);
    }

    public static String hashOtp(String otp) {
        try {
            if (SECRET == null || SECRET.length() < 32) {
                throw new IllegalStateException(
                    "OTP_HMAC_SECRET is missing or too short."
                );
            }

            Mac mac = Mac.getInstance("HmacSHA256");

            SecretKeySpec key = new SecretKeySpec(
                SECRET.getBytes(StandardCharsets.UTF_8),
                "HmacSHA256"
            );

            mac.init(key);

            byte[] hash = mac.doFinal(
                otp.getBytes(StandardCharsets.UTF_8)
            );

            return HexFormat.of().formatHex(hash);

        } catch (Exception e) {
            throw new RuntimeException("OTP hashing failed.", e);
        }
    }

    public static boolean matches(String submittedOtp, String storedHash) {
        if (submittedOtp == null || storedHash == null) {
            return false;
        }

        byte[] submittedHash = hashOtp(submittedOtp)
                .getBytes(StandardCharsets.UTF_8);

        byte[] existingHash = storedHash
                .getBytes(StandardCharsets.UTF_8);

        return MessageDigest.isEqual(submittedHash, existingHash);
    }
}
