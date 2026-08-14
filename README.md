🍔 FoodDoor2Door (Full-Stack Food Delivery System)
FoodDoor2Door is a robust, full-stack web application built using the Spring Boot framework and PostgreSQL. It provides a complete food ordering ecosystem supporting four distinct user roles: Admin, Customer, Restaurant Owner, and Delivery Person. The project focuses on strong backend architecture, relational database design, and secure third-party API integrations.

Java,SpringBoot,PostgreSQL, Razorpay

🛠️ Tech Stack
Backend: Core Java, Advanced Java, Spring Boot (MVC, Web, Data JPA)
Database: PostgreSQL, Hibernate ORM
Frontend: JSP, JSTL, HTML5, CSS3, Bootstrap 5, JavaScript
Integrations: Razorpay Payment Gateway API, JavaMailSender (SMTP)
Build Tool: Maven

✨ Key Features & Technical Highlights
1. Smart Session-Based Cart (Conflict Resolution)
Feature: A dynamic shopping cart that calculates real-time 5% GST and fetches variable delivery charges directly from the restaurant entity.
Technical Challenge Solved: Prevented a multi-restaurant ordering conflict. Since a database Order can only be linked to one Restaurant, I implemented a tracking mechanism in the session Cart model. If a user tries to add food from a different restaurant, the cart automatically clears, ensuring data integrity.
2. Razorpay Payment Gateway Integration
Feature: Secure online payment processing for UPI and Cards.
Technical Implementation: Utilized Spring Boot backend APIs to securely communicate with Razorpay servers. The backend generates a unique razorpay_order_id before the checkout page loads. This ID is passed to the frontend to trigger the Razorpay checkout popup, and the resulting payment_id is saved back to the PostgreSQL database to mark the order as "PAID".
3. Smart Search Engine
Feature: Customers can search for food items using keywords.
Technical Implementation: Leveraged Spring Data JPA Derived Queries to create a dynamic search that queries across multiple database columns (name, description, category) simultaneously using ContainingIgnoreCase conditions, providing fast and flexible search results.
4. Secure Authentication & Notifications
Feature: Multi-step OTP-based password recovery and automated order confirmation emails.
Technical Implementation: Configured JavaMailSender with SMTP. When a user forgets their password, a random 6-digit OTP is generated and sent via email, stored temporarily in an HttpSession, and verified against a 5-minute expiration timer.
5. Role-Based Access Control (RBAC)
Implemented strict session checks across controllers to ensure Customers, Owners, Admins, and Delivery Personnel only access their authorized endpoints and UI views.
🗄️ Database Design (Entity-Relationship)
The application uses a highly normalized PostgreSQL database schema:
User Table: Stores credentials and roles (Admin, User, Owner, Delivery).
Restaurant Table: Many-to-One relationship with User (Owner).
FoodItem Table: Many-to-One relationship with Restaurant.
Order Table: Many-to-One relationships with User (Customer), Restaurant, and User (Delivery Person). Includes Razorpay transaction IDs.
OrderItem Table: Junction table (Many-to-One with Order and FoodItem) storing historical price and quantity.
