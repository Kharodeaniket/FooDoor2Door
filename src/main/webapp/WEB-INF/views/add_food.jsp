<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Food Item</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-body p-4">
                        <h3 class="mb-4 text-center">Add Food Item</h3>
                        <form action="/food/save" method="post">
                            <!-- Pass the restaurantId hidden so the controller knows where to save it -->
                            <input type="hidden" name="restaurantId" value="${restaurantId}">
                            
                            <div class="mb-3">
                                <label>Food Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Description</label>
                                <textarea name="description" rows="3" class="form-control" required></textarea>
                            </div>
                            <div class="mb-3">
                                <label>Price (₹)</label>
                                <input type="number" step="0.01" name="price" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Category</label>
                                <select name="category" class="form-control">
                                    <option>Starters</option>
                                    <option>Main Course</option>
                                    <option>Biryani</option>
                                    <option>Desserts</option>
                                    <option>Beverages</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label>Food Type</label>
                                <select name="veg" class="form-control">
                                    <option value="true">Veg</option>
                                    <option value="false">Non-Veg</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-danger w-100">Save Food Item</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>