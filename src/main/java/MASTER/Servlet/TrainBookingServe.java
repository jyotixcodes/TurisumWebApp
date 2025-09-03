package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/TrainBookingServe")
public class TrainBookingServe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get train details from form
        int trainId = Integer.parseInt(request.getParameter("trainId"));
        double price = Double.parseDouble(request.getParameter("price"));
        String trainName = request.getParameter("trainName");
        String trainNo = request.getParameter("trainNo");
        String departure = request.getParameter("departure");
        String arrival = request.getParameter("arrival");
        String travelDate = request.getParameter("travelDate");
        String departureTime = request.getParameter("departureTime");
        String arrivalTime = request.getParameter("arrivalTime");
        String trainLogo = request.getParameter("trainLogo"); // ✅ new

        // Retrieve existing cart or create new
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        // Create CartItem
        CartItem item = new CartItem();
        item.setItemId(trainId);
        item.setItemName(trainName + " (" + trainNo + ") - " + departure + " to " + arrival + " on " + travelDate);
        item.setQuantity(0);	// default Quantity
        item.setPrice(price);
        item.setBookingType("train");
        item.setTrainLogo(trainLogo); // ✅ set train logo

        cart.add(item);
        session.setAttribute("cart", cart);

        // Redirect to train booking page
        response.sendRedirect("TrainBooking.jsp");
    }
}