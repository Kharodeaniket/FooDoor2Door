<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FoodDoor2Door</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar Fragment -->
<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/user/dashboard">🍔 FoodDoor2Door</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Smart Search Bar -->
            <form class="d-flex mx-auto" action="/food/search" method="GET">
                <input class="form-control me-2" type="search" name="keyword" placeholder="Search for food, cuisines..." required>
                <button class="btn btn-outline-light" type="submit">Search</button>
            </form>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="/cart/view">Cart</a></li>
                <li class="nav-item"><a class="nav-link" href="/order/history">My Orders</a></li>
                <li class="nav-item"><a class="btn btn-warning ms-2" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- This file doesn't close <html> or <body> because it gets included in other pages --><%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FoodDoor2Door</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar Fragment -->
<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/user/dashboard">🍔 FoodDoor2Door</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Smart Search Bar -->
            <form class="d-flex mx-auto" action="/food/search" method="GET">
                <input class="form-control me-2" type="search" name="keyword" placeholder="Search for food, cuisines..." required>
                <button class="btn btn-outline-light" type="submit">Search</button>
            </form>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="/cart/view">Cart</a></li>
                <li class="nav-item"><a class="nav-link" href="/order/history">My Orders</a></li>
                <li class="nav-item"><a class="btn btn-warning ms-2" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- This file doesn't close <html> or <body> because it gets included in other pages -->