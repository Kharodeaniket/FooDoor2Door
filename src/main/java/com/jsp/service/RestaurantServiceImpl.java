package com.jsp.service;

import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import com.jsp.repo.RestaurantRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class RestaurantServiceImpl implements RestaurantService {

    @Autowired
    private RestaurantRepo restaurantRepo;

    @Override
    public void saveRestaurant(Restaurant restaurant) {
        restaurantRepo.save(restaurant);
    }

    @Override
    public Restaurant getRestaurantById(int id) {
        return restaurantRepo.findById(id).orElse(null);
    }

    @Override
    public List<Restaurant> getRestaurantsByOwner(User owner) {
        return restaurantRepo.findByOwner(owner);
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        return restaurantRepo.findAll();
    }
}