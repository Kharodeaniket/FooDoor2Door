package com.jsp.controller;

import com.jsp.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AdminController {

    @Autowired
    private UserService userService;
    @Autowired
    private RestaurantService restaurantService;

    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        model.addAttribute("totalUsers", userService.getUsersByRole("USER").size());
        model.addAttribute("totalDeliveryPersons", userService.getUsersByRole("DELIVERY_PERSON").size());
        model.addAttribute("totalRestaurants", restaurantService.getAllRestaurants().size());
        
        return "admin_dashboard";
    }
}