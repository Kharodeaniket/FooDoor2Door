package com.jsp.controller;

import com.jsp.entity.User;
import com.jsp.service.EmailService;
import com.jsp.service.UserService;
import OTPUtil.OTPUtil;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class UserController {

    @Autowired
    private UserService userService;
    @Autowired
    private EmailService emailService;

    // ========== LOGIN & REGISTER PAGES ==========
    @GetMapping("/")
    public String loginPage() {
        return "login";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // ========== HANDLE REGISTRATION ==========
    @PostMapping("/register")
    public String registerUser(User user, Model model) {
        if (userService.findByEmail(user.getEmail()) != null) {
            model.addAttribute("msg", "Email already exists!");
            return "register";
        }
        if (user.getRole() == null || user.getRole().isEmpty()) {
            user.setRole("USER");
        }
        userService.saveUser(user);
        model.addAttribute("msg", "Registration Successful! Please Login.");
        return "login";
    }

    // ========== HANDLE LOGIN ==========
    @PostMapping("/login")
    public String login(@RequestParam String email, @RequestParam String password, HttpSession session, Model model) {
        User user = userService.findByEmail(email);

        if (user != null && user.getPassword().equals(password) && user.isActive()) {
            session.setAttribute("user", user);
            
            // Role-based redirection
            if (user.getRole().equals("ADMIN")) return "redirect:/admin/dashboard";
            if (user.getRole().equals("RESTAURANT_OWNER")) return "redirect:/owner/dashboard";
            if (user.getRole().equals("DELIVERY_PERSON")) return "redirect:/delivery/dashboard";
            
            return "redirect:/user/dashboard"; // Default for USER
        }

        model.addAttribute("msg", "Invalid Credentials or Account Inactive");
        return "login";
    }

    // ========== LOGOUT ==========
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // ========== FORGOT PASSWORD (OTP FLOW) ==========
    @GetMapping("/forgot")
    public String forgotPage(HttpSession session, Model model) {
        if (session.getAttribute("step") == null) {
            session.setAttribute("step", "email");
        }
        model.addAttribute("step", session.getAttribute("step"));
        return "forgot";
    }

    @PostMapping("/send-otp")
    public String sendOtp(@RequestParam String email, HttpSession session) {
        User user = userService.findByEmail(email);
        if (user == null) {
            session.setAttribute("msg", "Email not found");
            return "redirect:/forgot";
        }
        int otp = OTPUtil.generateOTP();
        session.setAttribute("otp", otp);
        session.setAttribute("resetEmail", email);
        session.setAttribute("step", "otp");
        emailService.sendOtpEmail(email, otp);
        session.setAttribute("msg", "OTP sent to your email");
        return "redirect:/forgot";
    }

    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam int otp, HttpSession session) {
        Integer sessionOtp = (Integer) session.getAttribute("otp");
        if (sessionOtp != null && sessionOtp.equals(otp)) {
            session.setAttribute("step", "reset");
        } else {
            session.setAttribute("msg", "Invalid OTP");
        }
        return "redirect:/forgot";
    }

    
    @GetMapping("/test")
    public String testPage() {
        return "test";
    }
    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam String password, HttpSession session) {
        String email = (String) session.getAttribute("resetEmail");
        if (email != null) {
            User user = userService.findByEmail(email);
            user.setPassword(password);
            userService.saveUser(user);
            session.invalidate();
            return "redirect:/?reset=success";
        }
        return "redirect:/forgot";
    }
}