package com.jsp.repo;

import com.jsp.entity.Order;
import com.jsp.entity.User;
import com.jsp.entity.Restaurant;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface OrderRepo extends JpaRepository<Order, Integer> {
    List<Order> findByUser(User user);
    List<Order> findByRestaurant(Restaurant restaurant);
    List<Order> findByDeliveryPerson(User deliveryPerson);
}