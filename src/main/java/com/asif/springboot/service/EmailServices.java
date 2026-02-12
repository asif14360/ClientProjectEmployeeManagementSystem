package com.asif.springboot.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;



@Service
public class EmailServices {

    @Autowired
    private JavaMailSender mailSender;

    public String sendOtpEmail(String toEmail) {
      
        String otp = ""+(int)(Math.random()*9000+1000);

        
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject("Your OTP Code");
        message.setText("Welcome To Asif Technologies\nYour OTP is: " + otp);

        // Send email
        mailSender.send(message);

        return otp;
    }
}
