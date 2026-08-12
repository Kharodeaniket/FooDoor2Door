package com.jsp.service;

import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import java.util.List;

public interface RestaurantService {
    void saveRestaurant(Restaurant restaurant);
    Restaurant getRestaurantById(int id);
    List<Restaurant> getRestaurantsByOwner(User owner);
    List<Restaurant> getAllRestaurants();
}