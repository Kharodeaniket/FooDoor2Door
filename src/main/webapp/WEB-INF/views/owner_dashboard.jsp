<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Owner Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Restaurant Owner Dashboard</h2>
        <a href="/logout" class="btn btn-danger float-end">Logout</a>
        <hr>
        
        <a href="/restaurant/add" class="btn btn-primary mb-4">+ Add New Restaurant</a>
        
        <div class="row">
            <c:forEach var="restaurant" items="${restaurants}">
                <div class="col-md-6 mb-3">
                    <div class="card shadow-sm">
                        <div class="card-body">
                            <h4 class="text-danger">${restaurant.name}</h4>
                            <p>${restaurant.address}, ${restaurant.city}</p>
                            <p>Delivery Charge: ₹${restaurant.deliveryCharge}</p>
                            <a href="/food/add?restaurantId=${restaurant.id}" class="btn btn-sm btn-outline-primary">Add Food</a>
                            <a href="/restaurant/menu?restaurantId=${restaurant.id}" class="btn btn-sm btn-outline-secondary">View Menu</a>
                            <a href="/restaurant/orders?restaurantId=${restaurant.id}" class="btn btn-sm btn-outline-success">View Orders</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>