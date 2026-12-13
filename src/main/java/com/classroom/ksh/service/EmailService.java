package com.classroom.ksh.service;

import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import com.classroom.ksh.enums.OtpPurpose;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    public void sendOtpEmail(String recipient, String otp, OtpPurpose purpose) throws MessagingException {
        String subject;
        String message;
        if (purpose == OtpPurpose.EMAIL_VERIFICATION) {
            subject = "Verify Your Email Address";
            message = "<h2>Email Verification</h2>"
                    + "<p>Your verification code is:</p>"
                    + "<h1>" + otp + "</h1>"
                    + "<p>This code expires in 10 minutes.</p>";
        } else {
            subject = "Password Reset Request";
            message = "<h2>Password Reset</h2>"
                    + "<p>Your password reset code is:</p>"
                    + "<h1>" + otp + "</h1>"
                    + "<p>This code expires in 10 minutes.</p>"
                    + "<p>If you did not request this, "
                    + "you can safely ignore this email.</p>";
        }

        MimeMessage mimeMessage = mailSender.createMimeMessage();
        MimeMessageHelper helper = new MimeMessageHelper(mimeMessage, true, "UTF-8");
        helper.setTo(recipient);
        helper.setSubject(subject);
        helper.setText(message, true);
        // Replace with your configured sender address.
        helper.setFrom(System.getenv("MAIL_USERNAME"));
        mailSender.send(mimeMessage);
    }
}
