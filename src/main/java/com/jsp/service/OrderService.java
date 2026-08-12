package com.jsp.service;

import com.jsp.entity.Order;
import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import java.util.List;

public interface OrderService {
    void saveOrder(Order order);
    Order getOrderById(int id);
    List<Order> getOrdersByUser(User user);
    List<Order> getOrdersByRestaurant(Restaurant restaurant);
    List<Order> getOrdersByDeliveryPerson(User deliveryPerson);
}