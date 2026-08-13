<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-4">
        <h2>Your Cart</h2>
        <hr>
        
        <c:if test="${empty cart.items}">
            <div class="alert alert-info">Your cart is empty. <a href="/user/dashboard">Browse restaurants</a></div>
        </c:if>

        <c:if test="${not empty cart.items}">
            <div class="row">
                <!-- Left Side: Items -->
                <div class="col-md-8">
                    <c:forEach var="item" items="${cart.items.values()}">
                        <div class="card mb-3 shadow-sm">
                            <div class="card-body d-flex justify-content-between align-items-center">
                                <div>
                                    <h5>${item.name}</h5>
                                    <p class="text-muted">₹${item.price} x ${item.quantity}</p>
                                </div>
                                <div class="d-flex align-items-center">
                                    <a href="/cart/decrease?foodId=${item.foodId}" class="btn btn-outline-secondary btn-sm">-</a>
                                    <span class="mx-2">${item.quantity}</span>
                                    <a href="/cart/increase?foodId=${item.foodId}" class="btn btn-outline-secondary btn-sm">+</a>
                                    <a href="/cart/remove?foodId=${item.foodId}" class="btn btn-danger btn-sm ms-3">Remove</a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <!-- Right Side: Bill Summary -->
                <div class="col-md-4">
                    <div class="card shadow-sm">
                        <div class="card-body">
                            <h4 class="mb-3">Bill Summary</h4>
                            <p>Subtotal: ₹${subtotal}</p>
                            <p>GST (5%): ₹${gst}</p>
                            <p>Delivery Charge: ₹${delivery}</p>
                            <hr>
                            <h4 class="text-danger">Total: ₹${total}</h4>
                            <a href="/checkout" class="btn btn-success w-100 mt-3">Proceed to Checkout</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>