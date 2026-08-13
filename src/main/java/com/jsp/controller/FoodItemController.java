package com.jsp.controller;

import com.jsp.entity.FoodItem;
import com.jsp.entity.Restaurant;
import com.jsp.service.FoodItemService;
import com.jsp.service.RestaurantService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class FoodItemController {

    @Autowired
    private FoodItemService foodItemService;
    @Autowired
    private RestaurantService restaurantService;

    // Show Add Food Form
    @GetMapping("/food/add")
    public String addFoodForm(@RequestParam int restaurantId, Model model) {
        model.addAttribute("restaurantId", restaurantId);
        return "add_food";
    }

    // Save Food Item
    @PostMapping("/food/save")
    public String saveFood(FoodItem foodItem, @RequestParam int restaurantId) {
        Restaurant restaurant = restaurantService.getRestaurantById(restaurantId);
        foodItem.setRestaurant(restaurant);
        foodItem.setAvailable(true);
        foodItemService.saveFood(foodItem);
        return "redirect:/restaurant/menu?restaurantId=" + restaurantId;
    }

    // SMART SEARCH ENDPOINT
    @GetMapping("/food/search")
    public String smartSearch(@RequestParam String keyword, Model model) {
        List<FoodItem> searchResults = foodItemService.smartSearch(keyword);
        model.addAttribute("foodItems", searchResults);
        model.addAttribute("keyword", keyword);
        return "search_results"; // We will create this JSP later
    }
    
    
    // Show Edit Food Form
    @GetMapping("/food/edit")
    public String editFoodForm(@RequestParam int foodId, Model model) {
        FoodItem food = foodItemService.getFoodById(foodId);
        model.addAttribute("food", food);
        return "edit_food";
    }

    // Handle Update Food Form
    @PostMapping("/food/update")
    public String updateFood(FoodItem foodItem) {
        // Preserve the restaurant mapping when updating
        FoodItem existingFood = foodItemService.getFoodById(foodItem.getId());
        foodItem.setRestaurant(existingFood.getRestaurant());
        
        foodItemService.saveFood(foodItem);
        return "redirect:/restaurant/menu?restaurantId=" + existingFood.getRestaurant().getId();
    }

    // Handle Delete Food
    @GetMapping("/food/delete")
    public String deleteFood(@RequestParam int foodId) {
        FoodItem food = foodItemService.getFoodById(foodId);
        int restaurantId = food.getRestaurant().getId();
        
        foodItemService.deleteFood(foodId);
        return "redirect:/restaurant/menu?restaurantId=" + restaurantId;
    }
}