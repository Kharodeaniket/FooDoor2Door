package com.jsp.service;

public interface EmailService {
	void sendOtpEmail(String toEmail, int otp);
    void sendOrderConfirmationEmail(String toEmail, int orderId, double totalAmount);
}
