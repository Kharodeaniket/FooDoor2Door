<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delivery Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Delivery Person Dashboard</h2>
        <a href="/logout" class="btn btn-danger float-end">Logout</a>
        <hr>
        
        <h4>Your Assigned Orders</h4>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Delivery Address</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td>#${order.id}</td>
                        <td>${order.deliveryAddress}</td>
                        <td><span class="badge bg-warning">${order.status}</span></td>
                        <td>
                            <a href="/order/updateStatus?orderId=${order.id}&status=OUT_FOR_DELIVERY" class="btn btn-sm btn-info">Out for Delivery</a>
                            <a href="/order/updateStatus?orderId=${order.id}&status=DELIVERED" class="btn btn-sm btn-success">Delivered</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>