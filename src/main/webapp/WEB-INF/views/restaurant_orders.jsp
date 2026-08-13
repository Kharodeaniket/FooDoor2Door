<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Restaurant Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h2>Incoming Orders</h2>
        <a href="/owner/dashboard" class="btn btn-secondary mb-3">Back to Dashboard</a>
        <hr>
        
        <c:if test="${empty orders}">
            <div class="alert alert-info">No orders yet.</div>
        </c:if>

        <c:forEach var="order" items="${orders}">
            <div class="card mb-4 shadow-sm">
                <div class="card-header bg-light">
                    <b>Order #${order.id}</b> | Status: <span class="badge bg-primary">${order.status}</span>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><b>Customer:</b> ${order.user.name}</p>
                            <p><b>Phone:</b> ${order.user.phone}</p>
                            <p><b>Delivery Address:</b> ${order.deliveryAddress}</p>
                        </div>
                        <div class="col-md-6">
                            <p><b>Items:</b></p>
                            <ul>
                                <c:forEach var="item" items="${order.orderItems}">
                                    <li>${item.foodItem.name} (Qty: ${item.quantity})</li>
                                </c:forEach>
                            </ul>
                            <p><b>Total: ₹${order.totalAmount}</b></p>
                            <p><b>Payment:</b> ${order.paymentMethod} (${order.paymentStatus})</p>
                        </div>
                    </div>
                    <hr>
                    <!-- Status Update Buttons -->
                    <a href="/order/updateStatus?orderId=${order.id}&status=PREPARING" class="btn btn-sm btn-warning">Mark Preparing</a>
                    <a href="/order/updateStatus?orderId=${order.id}&status=OUT_FOR_DELIVERY" class="btn btn-sm btn-info">Out for Delivery</a>
                    <a href="/order/updateStatus?orderId=${order.id}&status=DELIVERED" class="btn btn-sm btn-success">Mark Delivered</a>
                </div>
            </div>
        </c:forEach>
    </div>
</body>
</html>