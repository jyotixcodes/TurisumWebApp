package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddToCartServe")
public class AddToCartServe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get item details from request
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        double price = Double.parseDouble(request.getParameter("price"));
        String bookingType = request.getParameter("bookingType"); // flight, hotel, train, food, tour
        String itemName = request.getParameter("itemName");       
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        // Hotel-specific details
        int childQty = 0;
        int nights = 1;
        String location = "";

        if ("hotel".equalsIgnoreCase(bookingType)) {
            String childQtyParam = request.getParameter("childQty");
            String nightsParam = request.getParameter("nights");
            String locationParam = request.getParameter("location");

            childQty = (childQtyParam != null && !childQtyParam.isEmpty()) ? Integer.parseInt(childQtyParam) : 0;
            nights = (nightsParam != null && !nightsParam.isEmpty()) ? Integer.parseInt(nightsParam) : 1;
            location = (locationParam != null) ? locationParam : "";
        }

        // Get current cart from session
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        boolean found = false;
        // Check if item already exists in cart
        for (CartItem ci : cart) {
            if (ci.getItemId() == itemId && ci.getBookingType().equalsIgnoreCase(bookingType)) {
                ci.setQuantity(ci.getQuantity() + quantity);

                // Update hotel details if it's a hotel
                if ("hotel".equalsIgnoreCase(bookingType)) {
                    ci.setChildQty(ci.getChildQty() + childQty);
                    ci.setNights(nights); // you can decide whether to sum or overwrite nights
                    ci.setLocation(location);
                }

                found = true;
                break;
            }
        }

        // If item not found, add new
        if (!found) {
            CartItem newItem = new CartItem();
            newItem.setItemId(itemId);
            newItem.setItemName(itemName);
            newItem.setQuantity(quantity);
            newItem.setPrice(price);
            newItem.setBookingType(bookingType);

            if ("hotel".equalsIgnoreCase(bookingType)) {
                newItem.setChildQty(childQty);
                newItem.setNights(nights);
                newItem.setLocation(location);
            }

            cart.add(newItem);
        }

        // Save updated cart in session
        session.setAttribute("cart", cart);

        // Redirect to cart page
        response.sendRedirect("Cart.jsp");
    }
}