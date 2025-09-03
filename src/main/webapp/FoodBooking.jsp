<%@ page import="java.util.*" %>
<%@ page import="MASTER.Model.CartItem" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Booking</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body { background-color: #f8f9fa; }
    .booking-box {
        max-width: 600px;
        margin: 50px auto;
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
    }
</style>
<script>
    function updateTotal() {
        let qty = document.getElementById("qty").value;
        let price = parseFloat(document.getElementById("price").value);
        let total = qty * price;
        document.getElementById("total").innerText = "$" + total.toFixed(2);
    }
    window.onload = function() { updateTotal(); }
</script>
</head>
<body>
<div class="container booking-box">
    <h3 class="text-center">Confirm Your Food Booking</h3>

    <%
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if(cart == null || cart.isEmpty()){
            out.println("<h4 class='text-danger text-center'>No item selected!</h4>");
        } else {
            CartItem lastItem = cart.get(cart.size()-1);
    %>

    <form method="post" action="AddToCartServe">
        <!-- Hidden Inputs for CartItem -->
        <input type="hidden" name="itemId" value="<%= lastItem.getItemId() %>">
        <input type="hidden" name="itemName" value="<%= lastItem.getItemName() %>">
        <input type="hidden" name="price" id="price" value="<%= lastItem.getPrice() %>">
        <input type="hidden" name="bookingType" value="<%= lastItem.getBookingType() %>">

        <!-- Display Fields -->
        <div class="mb-3">
            <label class="form-label">Item:</label>
            <input type="text" class="form-control" value="<%= lastItem.getItemName() %>" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Price:</label>
            <input type="text" class="form-control" value="$<%= lastItem.getPrice() %>" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Quantity:</label>
            <input type="number" id="qty" name="quantity" class="form-control" value="1" min="1" onchange="updateTotal()">
        </div>

        <div class="mb-3">
            <label class="form-label">Total:</label>
            <h5 id="total">$<%= lastItem.getTotalPrice() %></h5>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success w-100">Confirm Booking</button>
            <a href="foodSearch.jsp" class="btn btn-secondary w-100 mt-2">Back</a>
        </div>
    </form>

    <%
        }
    %>
</div>
</body>
</html>