package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/FlightBookingServe")
public class FlightBookingServe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get flight details from form
        int flightId = Integer.parseInt(request.getParameter("flightId"));
        double price = Double.parseDouble(request.getParameter("price"));
        String flightName = request.getParameter("flightName");
        String flightNo = request.getParameter("flightNo");
        String origin = request.getParameter("origin");
        String destination = request.getParameter("destination");
        String flightDate = request.getParameter("flightDate");
        String takeoffTime = request.getParameter("takeoffTime");
        String landingTime = request.getParameter("landingTime");
        String flightLogo = request.getParameter("flightLogo"); // ✅ new

        // Retrieve existing cart or create new
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        // Create CartItem
        CartItem item = new CartItem();
        item.setItemId(flightId);
        item.setItemName(flightName + " (" + flightNo + ") - " + origin + " to " + destination + " on " + flightDate);
        item.setQuantity(0);
        item.setPrice(price);
        item.setBookingType("flight");
        item.setFlightLogo(flightLogo); // ✅ set flight logo

        cart.add(item);
        session.setAttribute("cart", cart);

        // Redirect to flight booking page
        response.sendRedirect("FlightBooking.jsp");
    }
}