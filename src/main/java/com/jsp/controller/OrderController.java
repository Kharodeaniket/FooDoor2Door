package com.jsp.controller;

import com.jsp.entity.*;
import com.jsp.model.Cart;
import com.jsp.model.CartItem;
import com.jsp.service.*;
import jakarta.servlet.http.HttpSession;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;
    @Autowired
    private RestaurantService restaurantService;
    @Autowired
    private FoodItemService foodItemService;
    @Autowired
    private UserService userService;
    @Autowired
    private EmailService emailService;

   

    // NEW: Endpoint to create Razorpay Order ID
    @PostMapping("/order/createRazorpayOrder")
    @ResponseBody
    public String createRazorpayOrder(@RequestParam double amount) {
        try {
            RazorpayClient razorpay = new RazorpayClient(razorpayKeyId, razorpayKeySecret);
            
            JSONObject orderRequest = new JSONObject();
            orderRequest.put("amount", (int)(amount * 100)); 
            orderRequest.put("currency", "INR");
            orderRequest.put("receipt", "receipt_order_123");

            // FIX: Using the fully qualified name so Java knows this is Razorpay's Order, not our Entity
            com.razorpay.Order razorpayOrder = razorpay.orders.create(orderRequest);
            return razorpayOrder.toString(); 
            
        } catch (RazorpayException e) {
            e.printStackTrace();
            return "{\"error\":\"Failed to create Razorpay order\"}";
        }
    }

    @PostMapping("/order/place")
    public String placeOrder(@RequestParam String deliveryAddress,
                             @RequestParam String paymentMethod,
                             @RequestParam(required = false) String razorpayPaymentId,
                             @RequestParam(required = false) String razorpayOrderId,
                             HttpSession session, Model model) {

        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");

        if (cart == null || cart.getItems().isEmpty() || user == null) return "redirect:/";

        // This is using OUR Entity Order
        Order order = new Order();
        order.setUser(user);
        order.setDeliveryAddress(deliveryAddress);
        order.setPaymentMethod(paymentMethod);
        order.setOrderTime(LocalDateTime.now());
        order.setStatus("PLACED");

        if (paymentMethod.equals("COD")) {
            order.setPaymentStatus("PENDING");
        } else if (paymentMethod.equals("RAZORPAY")) {
            order.setPaymentStatus("PAID");
            order.setRazorpayOrderId(razorpayOrderId);
        }

        Restaurant restaurant = restaurantService.getRestaurantById(cart.getRestaurantId());
        order.setRestaurant(restaurant);

        List<User> deliveryPersons = userService.getUsersByRole("DELIVERY_PERSON");
        if (!deliveryPersons.isEmpty()) {
            order.setDeliveryPerson(deliveryPersons.get(0));
        }

        List<OrderItem> orderItems = new ArrayList<>();
        double subtotal = 0;

        for (CartItem ci : cart.getItems().values()) {
            FoodItem food = foodItemService.getFoodById(ci.getFoodId());
            if (food != null) {
                OrderItem oi = new OrderItem();
                oi.setOrder(order);
                oi.setFoodItem(food);
                oi.setQuantity(ci.getQuantity());
                oi.setPrice(ci.getPrice());
                orderItems.add(oi);
                subtotal += ci.getPrice() * ci.getQuantity();
            }
        }

        double gst = subtotal * 0.05;
        double total = subtotal + gst + cart.getDeliveryCharge();

        order.setTotalAmount(total);
        order.setOrderItems(orderItems);

        orderService.saveOrder(order);

        emailService.sendOrderConfirmationEmail(user.getEmail(), order.getId(), total);

        session.removeAttribute("cart");

        model.addAttribute("order", order);
        return "order_success";
    }

    @GetMapping("/order/history")
    public String myOrders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/";

        model.addAttribute("orders", orderService.getOrdersByUser(user));
        return "my_orders";
    }

    @GetMapping("/restaurant/orders")
    public String restaurantOrders(@RequestParam int restaurantId, Model model) {
        Restaurant restaurant = restaurantService.getRestaurantById(restaurantId);
        model.addAttribute("orders", orderService.getOrdersByRestaurant(restaurant));
        return "restaurant_orders";
    }

    @GetMapping("/order/updateStatus")
    public String updateOrderStatus(@RequestParam int orderId, @RequestParam String status, HttpSession session) {
        Order order = orderService.getOrderById(orderId);
        order.setStatus(status);
        orderService.saveOrder(order);
        
        User user = (User) session.getAttribute("user");
        if (user != null && user.getRole().equals("DELIVERY_PERSON")) {
            return "redirect:/delivery/dashboard";
        }
        return "redirect:/restaurant/orders?restaurantId=" + order.getRestaurant().getId();
    }
    // Inject Razorpay keys from application.properties
    @Value("${razorpay.key.id}")
    private String razorpayKeyId;
    @Value("${razorpay.key.secret}")
    private String razorpayKeySecret;

    // Show Checkout Page (Generates Razorpay Order ID on page load)
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) return "redirect:/user/dashboard";

        double subtotal = cart.getTotalAmount();
        double gst = subtotal * 0.05;
        double delivery = cart.getDeliveryCharge();
        double total = subtotal + gst + delivery;

        model.addAttribute("subtotal", subtotal);
        model.addAttribute("gst", gst);
        model.addAttribute("delivery", delivery);
        model.addAttribute("total", total);

        // Create Razorpay Order ID right here
        try {
            RazorpayClient razorpay = new RazorpayClient(razorpayKeyId, razorpayKeySecret);
            JSONObject orderRequest = new JSONObject();
            orderRequest.put("amount", (int)(total * 100)); // amount in paise
            orderRequest.put("currency", "INR");
            orderRequest.put("receipt", "receipt_order_123");

            com.razorpay.Order razorpayOrder = razorpay.orders.create(orderRequest);
            
            // Pass these to the JSP so JavaScript can use them
            model.addAttribute("razorpayOrderId", razorpayOrder.get("id"));
            model.addAttribute("razorpayAmount", razorpayOrder.get("amount"));
            model.addAttribute("razorpayKeyId", razorpayKeyId);
            
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("razorpayError", "Could not initialize Razorpay. Please use COD.");
        }

        return "checkout";
    }
}