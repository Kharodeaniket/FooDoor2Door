package com.jsp.repo;

import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface RestaurantRepo extends JpaRepository<Restaurant, Integer> {
    List<Restaurant> findByOwner(User owner);
}