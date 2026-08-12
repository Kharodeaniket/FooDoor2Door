package com.jsp.controller;

import com.jsp.entity.FoodItem;
import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import com.jsp.service.FoodItemService;
import com.jsp.service.RestaurantService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class RestaurantController {

    @Autowired
    private RestaurantService restaurantService;
    @Autowired
    private FoodItemService foodItemService;

    // Owner Dashboard
    @GetMapping("/owner/dashboard")
    public String ownerDashboard(HttpSession session, Model model) {
        User owner = (User) session.getAttribute("user");
        if (owner == null) return "redirect:/";

        List<Restaurant> restaurants = restaurantService.getRestaurantsByOwner(owner);
        model.addAttribute("restaurants", restaurants);
        return "owner_dashboard";
    }
    // User Dashboard
    @GetMapping("/user/dashboard")
    public String userDashboard(Model model) {
        model.addAttribute("restaurants", restaurantService.getAllRestaurants());
        return "user_dashboard";
    }

    // Show Add Restaurant Form
    @GetMapping("/restaurant/add")
    public String addRestaurantForm() {
        return "add_restaurant";
    }

    // Save Restaurant
    @PostMapping("/restaurant/save")
    public String saveRestaurant(Restaurant restaurant, HttpSession session) {
        User owner = (User) session.getAttribute("user");
        if (owner == null) return "redirect:/";

        restaurant.setOwner(owner);
        restaurant.setActive(true);
        restaurantService.saveRestaurant(restaurant);
        return "redirect:/owner/dashboard";
    }

    // View Restaurant Menu (For Customers)
    @GetMapping("/restaurant/menu")
    public String viewMenu(@RequestParam int restaurantId, Model model) {
        Restaurant restaurant = restaurantService.getRestaurantById(restaurantId);
        List<FoodItem> foodItems = foodItemService.getFoodByRestaurant(restaurant);
        
        model.addAttribute("restaurant", restaurant);
        model.addAttribute("foodItems", foodItems);
        return "restaurant_menu";
    }
}