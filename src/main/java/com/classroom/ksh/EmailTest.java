package com.classroom.ksh;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;

public class EmailTest {

    public static void main(String[] args) {

        // Initialize Spring configuration
        AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext();

        context.register(MailConfig.class);
        context.refresh();

        try {

            // Retrieve JavaMailSender bean
            JavaMailSender mailSender = context.getBean(JavaMailSender.class);

            // Create email
            SimpleMailMessage message = new SimpleMailMessage();

            message.setFrom(System.getenv("MAIL_USERNAME"));
            message.setTo("thikyaw12345@gmail.com");
            message.setSubject("Classroom Project - Email Test");
            message.setText(
                    "Congratulations!\n\n"
                    + "Your Gmail SMTP configuration is working.\n"
                    + "Your Classroom project can now send emails."
            );

            // Send email
            mailSender.send(message);

            System.out.println("Email sent successfully!");

        } catch (Exception e) {

            System.out.println("Email sending failed!");
            e.printStackTrace();

        } finally {

            context.close();
        }
    }
}
