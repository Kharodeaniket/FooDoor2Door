<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Razorpay Script -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-body p-4">
                        <h3 class="mb-4">Checkout</h3>
                        
                        <div class="mb-4">
                            <h5>Bill Summary</h5>
                            <p>Subtotal: ₹${subtotal}</p>
                            <p>GST (5%): ₹${gst}</p>
                            <p>Delivery: ₹${delivery}</p>
                            <hr>
                            <h4 class="text-danger">Total: ₹${total}</h4>
                        </div>

                        <form action="/order/place" method="post" id="checkoutForm">
                            <div class="mb-3">
                                <label>Delivery Address</label>
                                <textarea name="deliveryAddress" class="form-control" required placeholder="Enter full address..."></textarea>
                            </div>
                            
                            <div class="mb-3">
                                <label>Payment Method</label><br>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" value="COD" id="cod" checked>
                                    <label class="form-check-label" for="cod">Cash on Delivery</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" value="RAZORPAY" id="razorpay">
                                    <label class="form-check-label" for="razorpay">Online Payment (UPI/Card)</label>
                                </div>
                            </div>
                            
                            <!-- Hidden fields populated by JSP -->
                            <input type="hidden" name="razorpayPaymentId" id="razorpayPaymentId">
                            <input type="hidden" name="razorpayOrderId" value="${razorpayOrderId}">

                            <button type="submit" class="btn btn-danger w-100">Place Order</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.getElementById("checkoutForm").addEventListener("submit", function(e) {
            if (document.getElementById("razorpay").checked) {
                e.preventDefault(); // Stop normal form submission
                
                // Get values from JSP model
                var razorpayOrderId = "${razorpayOrderId}";
                var razorpayAmount = "${razorpayAmount}";
                var razorpayKeyId = "${razorpayKeyId}";

                if (!razorpayOrderId) {
                    alert("Razorpay failed to initialize. Please use COD or refresh the page.");
                    return;
                }

                // Open Razorpay Checkout
                var options = {
                    "key": razorpayKeyId,
                    "amount": razorpayAmount,
                    "currency": "INR",
                    "name": "FoodDoor2Door",
                    "order_id": razorpayOrderId,
                    "handler": function (response) {
                        // Payment Successful!
                        document.getElementById("razorpayPaymentId").value = response.razorpay_payment_id;
                        document.getElementById("checkoutForm").submit(); // Submit form to save order
                    },
                    "theme": { "color": "#dc3545" }
                };
                var rzp1 = new Razorpay(options);
                rzp1.open();
            }
        });
    </script>
</body>
</html>