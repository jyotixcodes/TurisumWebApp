<%@ page import="MASTER.Dao.HotelDao" %>
<%@ page import="MASTER.Model.CartItem" %>
<%@ page import="MASTER.Dto.HotelDto" %>
<%@ page import="java.util.*" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hotel Booking</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body { background-color: #f8f9fa; }
    .booking-box {
        max-width: 700px;
        margin: 50px auto;
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        text-align: center;
    }
    .hotel-image {
        width: 100%;
        max-height: 300px;
        object-fit: cover;
        border-radius: 12px;
        margin-bottom: 20px;
    }
</style>
<script>
    function updateTotal() {
        let pricePerAdult = parseFloat(document.getElementById("priceAdult").value);
        let pricePerChild = parseFloat(document.getElementById("priceChild").value);
        let qtyAdults = parseInt(document.getElementById("adultQty").value);
        let qtyChildren = parseInt(document.getElementById("childQty").value);
        let nights = parseInt(document.getElementById("nights").value);

        if (isNaN(qtyAdults)) qtyAdults = 1;
        if (isNaN(qtyChildren)) qtyChildren = 0;
        if (isNaN(nights)) nights = 1;

        let total = ((qtyAdults * pricePerAdult) + (qtyChildren * pricePerChild)) * nights;
        document.getElementById("total").innerText = "$" + total.toFixed(2);
    }

    window.onload = function() { updateTotal(); }
</script>
</head>
<body>

<div class="container booking-box">
    <h3 class="text-center">Confirm Your Hotel Booking</h3>

    <%
        int hotelId = 0;
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.trim().isEmpty()) {
            try { hotelId = Integer.parseInt(idParam); } 
            catch (NumberFormatException e) { hotelId = 0; }
        }

        HotelDao hotelDao = new HotelDao();
        HotelDto hotel = null;

        if (hotelId > 0) {
            hotel = hotelDao.getHotelById(hotelId);
        }
    %>

    <%
        if (hotel != null) {
    %>

    <% if (hotel.getImage_url() != null && !hotel.getImage_url().trim().isEmpty()) { %>
        <img src="<%= hotel.getImage_url() %>" alt="Hotel Image" class="hotel-image">
    <% } %>

    <form method="post" action="AddToCartServe">
        <!-- Hidden inputs for cart -->
        <input type="hidden" name="itemId" value="<%= hotel.getId() %>">
        <input type="hidden" name="itemName" value="<%= hotel.getHotel_name() %>">
        <input type="hidden" name="price" id="priceAdult" value="<%= hotel.getPrice_per_night() %>">
        <input type="hidden" name="bookingType" value="hotel">
        <input type="hidden" id="priceChild" value="<%= hotel.getPrice_per_night().multiply(new java.math.BigDecimal("0.7")) %>">


        <div class="mb-3">
            <label class="form-label">Hotel Name:</label>
            <input type="text" class="form-control" value="<%= hotel.getHotel_name() %>" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Location:</label>
            <input type="text" class="form-control" value="<%= hotel.getLocation() %>" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Number of Adults (Max <%= hotel.getCapacity_adults() %>):</label>
            <input type="number" id="adultQty" name="quantity" class="form-control" value="1" min="1" max="<%= hotel.getCapacity_adults() %>" onchange="updateTotal()">
        </div>

        <div class="mb-3">
            <label class="form-label">Number of Children (Max <%= hotel.getCapacity_children() %>):</label>
            <input type="number" id="childQty" name="childQty" class="form-control" value="0" min="0" max="<%= hotel.getCapacity_children() %>" onchange="updateTotal()">
        </div>

        <div class="mb-3">
            <label class="form-label">Number of Nights:</label>
            <input type="number" id="nights" name="nights" class="form-control" value="1" min="1" onchange="updateTotal()">
        </div>

        <div class="mb-3">
            <label class="form-label">Total:</label>
            <h5 id="total"></h5>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success btn-lg w-100">Add to Cart</button>
            <a href="HotelList.jsp" class="btn btn-secondary btn-lg w-100 mt-2">Back</a>
        </div>
    </form>

    <%
        } else {
    %>
        <h4 class="text-danger">Hotel not found!</h4>
        <a href="HotelList.jsp" class="btn btn-secondary btn-lg mt-3">Back</a>
    <%
        }
    %>
</div>

</body>
</html>