package com.jsp.service;

import com.jsp.entity.FoodItem;
import com.jsp.entity.Restaurant;
import com.jsp.repo.FoodItemRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class FoodItemServiceImpl implements FoodItemService {

    @Autowired
    private FoodItemRepo foodItemRepo;

    @Override
    public void saveFood(FoodItem foodItem) {
        foodItemRepo.save(foodItem);
    }

    @Override
    public FoodItem getFoodById(int id) {
        return foodItemRepo.findById(id).orElse(null);
    }

    @Override
    public List<FoodItem> getFoodByRestaurant(Restaurant restaurant) {
        return foodItemRepo.findByRestaurant(restaurant);
    }

    // SMART SEARCH LOGIC
    @Override
    public List<FoodItem> smartSearch(String keyword) {
        return foodItemRepo.findByNameContainingIgnoreCaseOrDescriptionContainingIgnoreCaseOrCategoryContainingIgnoreCase(keyword, keyword, keyword);
    }

	@Override
	public void deleteFood(int id) {
		// TODO Auto-generated method stub
		foodItemRepo.deleteById(id);
		
	}
}