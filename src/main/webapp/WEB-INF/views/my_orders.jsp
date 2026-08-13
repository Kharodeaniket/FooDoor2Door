<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-4">
        <h2>My Order History</h2>
        <hr>
        
        <c:if test="${empty orders}">
            <div class="alert alert-info">You haven't placed any orders yet.</div>
        </c:if>

        <c:forEach var="order" items="${orders}">
            <div class="card mb-4 shadow-sm">
                <div class="card-header d-flex justify-content-between">
                    <span><b>Order #${order.id}</b></span>
                    <span class="badge bg-warning text-dark">${order.status}</span>
                </div>
                <div class="card-body">
                    <p><b>Restaurant:</b> ${order.restaurant.name}</p>
                    <p><b>Delivery Address:</b> ${order.deliveryAddress}</p>
                    <p><b>Payment:</b> ${order.paymentMethod} (${order.paymentStatus})</p>
                    <p><b>Total:</b> ₹${order.totalAmount}</p>
                    
                    <b>Items:</b>
                    <ul>
                        <c:forEach var="item" items="${order.orderItems}">
                            <li>${item.foodItem.name} (Qty: ${item.quantity}) - ₹${item.price * item.quantity}</li>
                        </c:forEach>
                    </ul>
                </div>
            </div>
        </c:forEach>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>