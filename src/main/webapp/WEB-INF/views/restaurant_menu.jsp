<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-4">
        <h2 class="mb-4">${restaurant.name} - Menu</h2>
        <p class="text-muted">${restaurant.address}, ${restaurant.city}</p>
        <hr>

        <div class="row">
            <c:forEach var="item" items="${foodItems}">
                <div class="col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">
                                ${item.name} 
                                <c:choose>
                                    <c:when test="${item.veg}">
                                        <span class="badge bg-success">Veg</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Non-Veg</span>
                                    </c:otherwise>
                                </c:choose>
                            </h5>
                            <p class="card-text text-muted">${item.description}</p>
                            <h6 class="text-danger">₹${item.price}</h6>
                            
                            <!-- CUSTOMER VIEW -->
                            <c:if test="${sessionScope.user.role == 'USER'}">
                                <form action="/cart/add" method="post" class="mt-3">
                                    <input type="hidden" name="foodId" value="${item.id}">
                                    <div class="input-group" style="max-width: 200px;">
                                        <span class="input-group-text">Qty</span>
                                        <input type="number" name="quantity" value="1" min="1" class="form-control">
                                        <button type="submit" class="btn btn-warning">Add to Cart</button>
                                    </div>
                                </form>
                            </c:if>

                            <!-- OWNER VIEW -->
                            <c:if test="${sessionScope.user.role == 'RESTAURANT_OWNER'}">
                                <div class="mt-3">
                                    <a href="/food/edit?foodId=${item.id}" class="btn btn-sm btn-primary">Edit</a>
                                    <a href="/food/delete?foodId=${item.id}" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this item?')">Delete</a>
                                </div>
                            </c:if>
                            
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>