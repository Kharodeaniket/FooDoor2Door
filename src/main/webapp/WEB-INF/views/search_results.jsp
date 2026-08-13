<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-4">
        <h2>Search Results for: "${keyword}"</h2>
        <hr>
        
        <c:if test="${empty foodItems}">
            <div class="alert alert-warning">No food items found matching your search.</div>
        </c:if>

        <div class="row">
            <c:forEach var="item" items="${foodItems}">
                <div class="col-md-4 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">
                                ${item.name}
                                <c:choose>
                                    <c:when test="${item.veg}"><span class="badge bg-success">Veg</span></c:when>
                                    <c:otherwise><span class="badge bg-danger">Non-Veg</span></c:otherwise>
                                </c:choose>
                            </h5>
                            <p class="text-muted">${item.description}</p>
                            <h6 class="text-danger">₹${item.price}</h6>
                            <p class="small">From: <b>${item.restaurant.name}</b></p>
                            
                            <form action="/cart/add" method="post">
                                <input type="hidden" name="foodId" value="${item.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="btn btn-sm btn-warning">Add to Cart</button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>