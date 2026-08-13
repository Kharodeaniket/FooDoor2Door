<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5 text-center">
        <div class="card shadow-sm p-5">
            <h1 class="text-success">🎉 Order Placed Successfully!</h1>
            <p class="lead">Thank you for your order. Your food is being prepared.</p>
            <hr>
            <h4>Order ID: #${order.id}</h4>
            <h5>Total Amount: ₹${order.totalAmount}</h5>
            <p>Payment Method: ${order.paymentMethod} (${order.paymentStatus})</p>
            <p>Delivery Address: ${order.deliveryAddress}</p>
            
            <div class="mt-4">
                <a href="/user/dashboard" class="btn btn-primary">Back to Home</a>
                <a href="/order/history" class="btn btn-info">View My Orders</a>
            </div>
        </div>
    </div>
</body>
</html>