package com.jsp.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
    private Map<Integer, CartItem> items = new HashMap<>();
    private int restaurantId;
    private String restaurantName;
    private double deliveryCharge;

    public Map<Integer, CartItem> getItems() { return items; }

    public void addItem(CartItem item) {
        if (items.containsKey(item.getFoodId())) {
            CartItem existing = items.get(item.getFoodId());
            existing.setQuantity(existing.getQuantity() + item.getQuantity());
        } else {
            items.put(item.getFoodId(), item);
        }
    }

    public void removeItem(int foodId) { items.remove(foodId); }

    public double getTotalAmount() {
        return items.values().stream()
                .mapToDouble(i -> i.getPrice() * i.getQuantity())
                .sum();
    }

    public void increaseQuantity(int foodId) {
        if (items.containsKey(foodId)) {
            items.get(foodId).setQuantity(items.get(foodId).getQuantity() + 1);
        }
    }

    public void decreaseQuantity(int foodId) {
        if (items.containsKey(foodId)) {
            CartItem item = items.get(foodId);
            if (item.getQuantity() <= 1) {
                items.remove(foodId);
            } else {
                item.setQuantity(item.getQuantity() - 1);
            }
        }
    }

    public void clearCart() { items.clear(); }

    public int getRestaurantId() { return restaurantId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    public String getRestaurantName() { return restaurantName; }
    public void setRestaurantName(String restaurantName) { this.restaurantName = restaurantName; }
    public double getDeliveryCharge() { return deliveryCharge; }
    public void setDeliveryCharge(double deliveryCharge) { this.deliveryCharge = deliveryCharge; }
}