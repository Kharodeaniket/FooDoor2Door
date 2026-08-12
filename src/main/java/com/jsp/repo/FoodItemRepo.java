package com.jsp.repo;

import com.jsp.entity.FoodItem;
import com.jsp.entity.Restaurant;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface FoodItemRepo extends JpaRepository<FoodItem, Integer> {
    
    List<FoodItem> findByRestaurant(Restaurant restaurant);

    // SMART SEARCH: Searches Name, Description, AND Category at the same time!
    List<FoodItem> findByNameContainingIgnoreCaseOrDescriptionContainingIgnoreCaseOrCategoryContainingIgnoreCase(
        String name, String description, String category
    );
}