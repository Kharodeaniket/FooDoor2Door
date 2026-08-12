<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <!-- Including the Navbar -->
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-4">
        <h2 class="mb-4">Available Restaurants</h2>
        
        <!-- If there are no restaurants yet, it will just be empty. That is normal! -->
        <div class="row">
            <c:forEach var="restaurant" items="${restaurants}">
                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title text-danger">${restaurant.name}</h5>
                            <p class="card-text text-muted">${restaurant.address}, ${restaurant.city}</p>
                            <p class="card-text"><small>🚚 Delivery Charge: ₹${restaurant.deliveryCharge}</small></p>
                            
                            <c:choose>
                                <c:when test="${restaurant.active}">
                                    <span class="badge bg-success mb-2">Open</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary mb-2">Closed</span>
                                </c:otherwise>
                            </c:choose>
                            
                            <br>
                            <a href="/restaurant/menu?restaurantId=${restaurant.id}" class="btn btn-outline-danger mt-2">View Menu</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>