package com.classroom.ksh;

import java.security.SecureRandom;
import java.util.Base64;

public class SecretGenerator {

    public static void main(String[] args) {

        byte[] secret = new byte[32];

        new SecureRandom().nextBytes(secret);

        String result = Base64.getEncoder()
                .encodeToString(secret);

        System.out.println(result);
        
        System.out.println(
        	    System.getenv("OTP_HMAC_SECRET") + System.getenv("MAIL_USERNAME") + System.getenv("MAIL_PASSWORD")
        	);
    }
}
