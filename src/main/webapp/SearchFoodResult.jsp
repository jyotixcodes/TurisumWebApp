<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.FoodDao" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Search Results</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body { background-color: #f8f9fa; }
    .blur-bg {
        position: fixed;
        top: 0;
        left: 0;
        height: 100%;
        width: 100%;
        background-image: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e');
        background-size: cover;
        background-position: center;
        filter: blur(1px);
        z-index: -1;
    }
    .table thead th { background-color: #0d6efd; color: white; }
    .food-price { color: green; font-weight: bold; text-align: center; }
    .clickable-row { cursor: pointer; }
</style>
</head>
<body>
<div class="blur-bg"></div>

<div class="container mt-4">
    <h3 class="text-center mb-4">Food Search Results</h3>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Meal Type</th>
                <th>Food Type</th>
                <th>Cuisine Type</th>
                <th>Price</th>
            </tr>
        </thead>
        <tbody>
        <%
            String mealFilter = request.getParameter("mealType");
            String foodTypeFilter = request.getParameter("foodType");
            String cuisineFilter = request.getParameter("cuisineType");

            FoodDao fdao = new FoodDao();
            ResultSet rs = fdao.getAllFoodItems();
            boolean found = false;

            while (rs != null && rs.next()) {
                String meal = rs.getString("meal_type");
                String foodType = rs.getString("food_type");
                String cuisine = rs.getString("cuisine_type");
                double price = rs.getDouble("price");
                int foodId = rs.getInt("ID");

                if (mealFilter != null && !mealFilter.isEmpty() && !mealFilter.equals(meal)) continue;
                if (foodTypeFilter != null && !foodTypeFilter.isEmpty() && !foodTypeFilter.equals(foodType)) continue;
                if (cuisineFilter != null && !cuisineFilter.isEmpty() && !cuisineFilter.equals(cuisine)) continue;

                found = true;
        %>
            <tr class="clickable-row" onclick="document.getElementById('cartForm<%=foodId%>').submit();">
                <form id="cartForm<%=foodId%>" action="FoodBookingServe" method="post">
                    <input type="hidden" name="foodId" value="<%= foodId %>">
                    <input type="hidden" name="price" value="<%= price %>">
                    <input type="hidden" name="mealType" value="<%= meal %>">
                    <input type="hidden" name="foodType" value="<%= foodType %>">
                    <input type="hidden" name="cuisineType" value="<%= cuisine %>">
                </form>
                <td><%= foodId %></td>
                <td><%= meal %></td>
                <td><%= foodType %></td>
                <td><%= cuisine %></td>
                <td class="food-price">$<%= price %></td>
            </tr>
        <%
            }
            if (!found) {
        %>
            <tr>
                <td colspan="5" class="text-center text-danger">No food items found matching your criteria.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>