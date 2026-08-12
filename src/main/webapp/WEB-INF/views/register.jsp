<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - FoodDoor2Door</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h3 class="text-center mb-4">Create Account</h3>
                        
                        <c:if test="${not empty msg}">
                            <div class="alert alert-warning">${msg}</div>
                        </c:if>

                        <form action="/register" method="post">
                            <div class="mb-3">
                                <label>Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Email</label>
                                <input type="email" name="email" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Phone</label>
                                <input type="text" name="phone" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Password</label>
                                <input type="password" name="password" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Register As</label>
                                <select name="role" class="form-control">
                                    <option value="USER">Customer</option>
                                    <option value="RESTAURANT_OWNER">Restaurant Owner</option>
                                    <option value="DELIVERY_PERSON">Delivery Person</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-danger w-100">Register</button>
                        </form>
                        
                        <div class="text-center mt-3">
                            <a href="/">Already have an account? Login</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>	