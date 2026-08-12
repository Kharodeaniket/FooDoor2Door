package com.jsp.service;

import com.jsp.entity.Order;
import com.jsp.entity.Restaurant;
import com.jsp.entity.User;
import com.jsp.repo.OrderRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderRepo orderRepo;

    @Override
    public void saveOrder(Order order) {
        orderRepo.save(order);
    }

    @Override
    public Order getOrderById(int id) {
        return orderRepo.findById(id).orElse(null);
    }

    @Override
    public List<Order> getOrdersByUser(User user) {
        return orderRepo.findByUser(user);
    }

    @Override
    public List<Order> getOrdersByRestaurant(Restaurant restaurant) {
        return orderRepo.findByRestaurant(restaurant);
    }

    @Override
    public List<Order> getOrdersByDeliveryPerson(User deliveryPerson) {
        return orderRepo.findByDeliveryPerson(deliveryPerson);
    }
}