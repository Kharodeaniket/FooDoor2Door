<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Food Item</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-body p-4">
                        <h3 class="mb-4 text-center">Edit Food Item</h3>
                        <form action="/food/update" method="post">
                            <input type="hidden" name="id" value="${food.id}">
                            
                            <div class="mb-3">
                                <label>Food Name</label>
                                <input type="text" name="name" value="${food.name}" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Description</label>
                                <textarea name="description" rows="3" class="form-control" required>${food.description}</textarea>
                            </div>
                            <div class="mb-3">
                                <label>Price (₹)</label>
                                <input type="number" step="0.01" name="price" value="${food.price}" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Category</label>
                                <select name="category" class="form-control">
                                    <option ${food.category == 'Starters' ? 'selected' : ''}>Starters</option>
                                    <option ${food.category == 'Main Course' ? 'selected' : ''}>Main Course</option>
                                    <option ${food.category == 'Biryani' ? 'selected' : ''}>Biryani</option>
                                    <option ${food.category == 'Desserts' ? 'selected' : ''}>Desserts</option>
                                    <option ${food.category == 'Beverages' ? 'selected' : ''}>Beverages</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label>Food Type</label>
                                <!-- CHANGED name to "veg" -->
                                <select name="veg" class="form-control">
                                    <option value="true" ${food.veg ? 'selected' : ''}>Veg</option>
                                    <option value="false" ${!food.veg ? 'selected' : ''}>Non-Veg</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-danger w-100">Update Food Item</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>