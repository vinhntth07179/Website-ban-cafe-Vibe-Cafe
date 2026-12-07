package com.vibecafe.util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.util.Properties;

public class EmailUtil {

    private static final String FROM_EMAIL = "your-email@gmail.com";
    private static final String APP_PASSWORD = "your-16-char-app-password";

    public static void sendOtpEmail(String toEmail, String otp) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Vibe Cafe - Ma xac thuc OTP doi mat khau");
            message.setText(
                "Xin chao,\n\n"
                + "Ma OTP xac thuc quen mat khau cua ban la: " + otp + "\n"
                + "Ma co hieu luc trong 10 phut. Vui long khong chia se ma nay cho nguoi khac."
            );
            Transport.send(message);
        } catch (MessagingException e) {
            throw new RuntimeException("Loi gui email OTP: " + e.getMessage(), e);
        }
    }
}
