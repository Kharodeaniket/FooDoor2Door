<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forgot Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <div class="card-body p-4">
                        <h3 class="text-center mb-4">Forgot Password</h3>
                        
                        <c:if test="${not empty msg}">
                            <div class="alert alert-info">${msg}</div>
                        </c:if>

                        <!-- Step 1: Email -->
                        <c:if test="${step == 'email'}">
                            <form action="/send-otp" method="post">
                                <div class="mb-3">
                                    <label>Enter your Email</label>
                                    <input type="email" name="email" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-danger w-100">Send OTP</button>
                            </form>
                        </c:if>

                        <!-- Step 2: OTP -->
                        <c:if test="${step == 'otp'}">
                            <form action="/verify-otp" method="post">
                                <div class="mb-3">
                                    <label>Enter 6-digit OTP</label>
                                    <input type="number" name="otp" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-danger w-100">Verify OTP</button>
                            </form>
                        </c:if>

                        <!-- Step 3: Reset Password -->
                        <c:if test="${step == 'reset'}">
                            <form action="/reset-password" method="post">
                                <div class="mb-3">
                                    <label>New Password</label>
                                    <input type="password" name="password" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-success w-100">Reset Password</button>
                            </form>
                        </c:if>

                        <div class="text-center mt-3">
                            <a href="/">Back to Login</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>