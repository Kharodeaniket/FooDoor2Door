package com.jsp.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailServiceImpl implements EmailService {

    @Autowired
    private JavaMailSender mailSender;

    @Override
    public void sendOtpEmail(String toEmail, int otp) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject("FoodDoor2Door - Password Reset OTP");
        message.setText("Dear User,\n\nYour OTP for resetting your password is: " + otp + 
                        "\n\nThis OTP is valid for 5 minutes.\n\nThank You,\nFoodDoor2Door Team");
        mailSender.send(message);
    }

    @Override
    public void sendOrderConfirmationEmail(String toEmail, int orderId, double totalAmount) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject("FoodDoor2Door - Order Placed Successfully! #" + orderId);
        message.setText("Dear Customer,\n\nYour order has been placed successfully.\n" +
                         "Order ID: " + orderId + "\n" +
                         "Total Amount: ₹" + totalAmount + "\n\n" +
                         "You can track your order status on the app.\n\nThank You,\nFoodDoor2Door Team");
        mailSender.send(message);
    }
}