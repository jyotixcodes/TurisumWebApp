<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.FoodDao" %>
<%@ page import="MASTER.Dto.FoodDto" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Food Chart - Tripzy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
            --accent-color: #45b7d1;
            --dark-color: #2c3e50;
            --light-color: #f8f9fa;
            --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-secondary: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            --gradient-food: linear-gradient(135deg, #ff9966 0%, #ff5722 100%);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            line-height: 1.6;
            overflow: hidden;
            background: #f8f9fa;
            height: 100vh;
        }

        .food-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1555939594-58d7cb561ad1') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .food-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--gradient-primary);
            opacity: 0.15;
            z-index: 1;
        }

        .main-container {
            position: relative;
            z-index: 2;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .food-chart-wrapper {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            width: 100%;
            max-width: 1200px;
            height: 85vh;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        .chart-header {
            background: var(--gradient-food);
            color: white;
            padding: 15px 20px;
            text-align: center;
            border-radius: 20px 20px 0 0;
        }

        .chart-header h1 {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .chart-header i {
            font-size: 2rem;
        }

        .chart-content {
            flex: 1;
            overflow-y: auto;
            padding: 20px;
        }

        .chart-content::-webkit-scrollbar {
            width: 6px;
        }

        .chart-content::-webkit-scrollbar-track {
            background: rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }

        .chart-content::-webkit-scrollbar-thumb {
            background: var(--gradient-accent);
            border-radius: 10px;
        }

        .meal-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            margin-bottom: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .meal-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.12);
        }

        .meal-header {
            background: var(--gradient-primary);
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
            padding: 12px 20px;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .meal-body {
            padding: 15px;
        }

        .food-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 3px;
            margin-bottom: 15px;
        }

        .food-table thead th {
            background: var(--secondary-color);
            color: white;
            font-weight: 600;
            text-align: center;
            padding: 10px;
            border: none;
            font-size: 0.9rem;
        }

        .food-table thead th:first-child {
            border-radius: 10px 0 0 10px;
        }

        .food-table thead th:last-child {
            border-radius: 0 10px 10px 0;
        }

        .food-table tbody td {
            background: #fff;
            padding: 10px;
            vertical-align: middle;
            border: none;
            font-size: 0.85rem;
            transition: all 0.2s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .food-table tbody tr:hover td {
            background: #f0f8ff;
            transform: translateY(-1px);
        }

        .food-table tbody td:first-child {
            border-radius: 10px 0 0 10px;
            text-align: center;
            font-weight: 600;
            color: var(--dark-color);
        }

        .food-table tbody td:last-child {
            border-radius: 0 10px 10px 0;
        }

        .cuisine-name {
            color: var(--dark-color);
            font-weight: 600;
        }

        .veg-price {
            color: #28a745;
            font-weight: 700;
            text-align: center;
        }

        .nonveg-price {
            color: #dc3545;
            font-weight: 700;
            text-align: center;
        }

        .price-na {
            color: #6c757d;
            text-align: center;
            font-style: italic;
        }

        .rupee-symbol {
            font-family: Arial, sans-serif;
            font-weight: bold;
        }

        .empty-state {
            text-align: center;
            color: var(--dark-color);
            padding: 40px 20px;
        }

        .empty-state i {
            font-size: 3rem;
            color: var(--secondary-color);
            margin-bottom: 15px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .main-container {
                padding: 10px;
            }

            .food-chart-wrapper {
                height: 90vh;
            }

            .chart-header h1 {
                font-size: 1.5rem;
            }

            .chart-content {
                padding: 15px;
            }

            .meal-header {
                font-size: 1rem;
                padding: 10px 15px;
            }

            .meal-body {
                padding: 12px;
            }

            .food-table thead th,
            .food-table tbody td {
                padding: 8px;
                font-size: 0.75rem;
            }
        }

        @media (max-width: 480px) {
            .chart-header h1 {
                font-size: 1.3rem;
            }

            .food-table thead th,
            .food-table tbody td {
                padding: 6px;
                font-size: 0.7rem;
            }
        }
    </style>
</head>
<body>

<div class="food-hero"></div>

<div class="main-container">
    <div class="food-chart-wrapper">
        <div class="chart-header">
            <h1>
                <i class="fas fa-chart-bar"></i>
                Food Chart
            </h1>
        </div>

        <div class="chart-content">
            <%
                FoodDao fdao = new FoodDao();
                ResultSet rs = fdao.getAllFoodItems(); // Always fetch fresh data

                // Group data in JSP - this works with your existing DAO method
                java.util.Map<String, java.util.Map<String, java.util.Map<String, Double>>> mealMap = new java.util.TreeMap<>();

                while(rs != null && rs.next()) {
                    String meal = rs.getString("meal_type");
                    String cuisine = rs.getString("cuisine_type");
                    String foodType = rs.getString("food_type");
                    double price = rs.getDouble("price");

                    mealMap.putIfAbsent(meal, new java.util.TreeMap<>());
                    mealMap.get(meal).putIfAbsent(cuisine, new java.util.HashMap<>());
                    mealMap.get(meal).get(cuisine).put(foodType, price);
                }

                if (mealMap.isEmpty()) {
            %>
                <div class="empty-state">
                    <i class="fas fa-utensils"></i>
                    <h3>No Food Items Available</h3>
                    <p>Please add some food items to display the chart.</p>
                </div>
            <%
                } else {
                    String[] mealOrder = {"Breakfast", "Lunch", "Dinner", "Snacks", "Beverages"};
                    for(String meal : mealOrder) {
                        if(!mealMap.containsKey(meal)) continue;
            %>
            <div class="meal-card">
                <div class="meal-header">
                    <i class="fas fa-clock"></i>
                    <%= meal %>
                </div>
                <div class="meal-body">
                    <table class="food-table">
                        <thead>
                            <tr>
                                <th style="width: 15%;">#</th>
                                <th style="width: 35%;">Cuisine</th>
                                <th style="width: 25%;">Veg Price</th>
                                <th style="width: 25%;">Non-Veg Price</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            int count = 1;
                            for(String cuisine : mealMap.get(meal).keySet()) {
                                java.util.Map<String, Double> prices = mealMap.get(meal).get(cuisine);
                                Double vegPrice = prices.get("Veg");
                                Double nonVegPrice = prices.get("Non-Veg");
                                // Handle "Non" entries (typo in your data)
                                if (nonVegPrice == null) nonVegPrice = prices.get("Non");
                        %>
                            <tr>
                                <td><%= count++ %></td>
                                <td class="cuisine-name"><%= cuisine %></td>
                                <td class="<%= vegPrice != null ? "veg-price" : "price-na" %>">
                                    <% if (vegPrice != null) { %>
                                        <span class="rupee-symbol">₹</span><%= String.format("%.2f", vegPrice) %>
                                    <% } else { %>
                                        N/A
                                    <% } %>
                                </td>
                                <td class="<%= nonVegPrice != null ? "nonveg-price" : "price-na" %>">
                                    <% if (nonVegPrice != null) { %>
                                        <span class="rupee-symbol">₹</span><%= String.format("%.2f", nonVegPrice) %>
                                    <% } else { %>
                                        N/A
                                    <% } %>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>