package com.jsp.service;

import com.jsp.entity.FoodItem;
import com.jsp.entity.Restaurant;
import java.util.List;

public interface FoodItemService {
    void saveFood(FoodItem foodItem);
    FoodItem getFoodById(int id);
    List<FoodItem> getFoodByRestaurant(Restaurant restaurant);
    List<FoodItem> smartSearch(String keyword);
    void deleteFood(int id);
}