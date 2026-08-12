package com.jsp.controller;

import com.jsp.entity.FoodItem;
import com.jsp.model.Cart;
import com.jsp.model.CartItem;
import com.jsp.service.FoodItemService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class CartController {

    @Autowired
    private FoodItemService foodItemService;

    // Add to Cart
    @PostMapping("/cart/add")
    public String addToCart(@RequestParam int foodId, @RequestParam int quantity, HttpSession session) {
        if (quantity <= 0) quantity = 1;

        Cart cart = (Cart) session.getAttribute("cart");
        FoodItem item = foodItemService.getFoodById(foodId);

        if (item == null) return "redirect:/user/dashboard";

        // Multi-Restaurant Logic: Clear cart if switching restaurants
        if (cart == null) {
            cart = new Cart();
        } else if (cart.getRestaurantId() != 0 && cart.getRestaurantId() != item.getRestaurant().getId()) {
            cart.clearCart();
        }

        // Set dynamic delivery charge and restaurant details
        cart.setRestaurantId(item.getRestaurant().getId());
        cart.setRestaurantName(item.getRestaurant().getName());
        cart.setDeliveryCharge(item.getRestaurant().getDeliveryCharge());

        CartItem cartItem = new CartItem(item.getId(), item.getName(), item.getPrice(), quantity, item.getName());
        cart.addItem(cartItem);
        session.setAttribute("cart", cart);

        return "redirect:/cart/view";
    }

    // View Cart
    @GetMapping("/cart/view")
    public String viewCart(HttpSession session, Model model) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            cart.setDeliveryCharge(0);
        }

        double subtotal = cart.getTotalAmount();
        double gst = subtotal * 0.05; // 5% GST
        double delivery = cart.getDeliveryCharge();
        double total = subtotal + gst + delivery;

        model.addAttribute("cart", cart);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("gst", gst);
        model.addAttribute("delivery", delivery);
        model.addAttribute("total", total);

        return "cart";
    }

    // Remove Item
    @GetMapping("/cart/remove")
    public String removeItem(@RequestParam int foodId, HttpSession session) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart != null) cart.removeItem(foodId);
        return "redirect:/cart/view";
    }

    // Increase Quantity
    @GetMapping("/cart/increase")
    public String increaseQty(@RequestParam int foodId, HttpSession session) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart != null) cart.increaseQuantity(foodId);
        return "redirect:/cart/view";
    }

    // Decrease Quantity
    @GetMapping("/cart/decrease")
    public String decreaseQty(@RequestParam int foodId, HttpSession session) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart != null) cart.decreaseQuantity(foodId);
        return "redirect:/cart/view";
    }
}