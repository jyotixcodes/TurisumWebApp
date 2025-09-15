package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddToCartServe")
public class AddToCartServe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        try {
            // Get item details from request
            int itemId = Integer.parseInt(request.getParameter("itemId"));
            String itemName = request.getParameter("itemName");
            String bookingType = request.getParameter("bookingType"); // flight, hotel, train, food, tour
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double price = Double.parseDouble(request.getParameter("price")); // Price per unit or per night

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

            // Calculate total price based on booking type
            double totalPrice;
            
            if ("hotel".equalsIgnoreCase(bookingType)) {
                // Hotel pricing: (adults * full_price + children * 70%_price) * nights
                double adultPrice = price; // Full price per adult per night
                double childPrice = price * 0.7; // 70% price for children per night
                totalPrice = ((quantity * adultPrice) + (childQty * childPrice)) * nights;
            } else {
                // Standard pricing for other services: quantity * price
                totalPrice = quantity * price;
            }

            // Get current cart from session
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
            }

            boolean itemFound = false;
            
            // Check if item already exists in cart
            for (CartItem cartItem : cart) {
                if (cartItem.getItemId() == itemId && cartItem.getBookingType().equalsIgnoreCase(bookingType)) {
                    // Update existing item quantities
                    cartItem.setQuantity(cartItem.getQuantity() + quantity);

                    if ("hotel".equalsIgnoreCase(bookingType)) {
                        cartItem.setChildQty(cartItem.getChildQty() + childQty);
                        cartItem.setNights(nights); // Overwrite nights (you can change this logic if needed)
                        cartItem.setLocation(location);
                        
                        // Recalculate total price for updated quantities
                        double newAdultPrice = price;
                        double newChildPrice = price * 0.7;
                        double newTotalPrice = ((cartItem.getQuantity() * newAdultPrice) + (cartItem.getChildQty() * newChildPrice)) * nights;
                        cartItem.setTotalPrice(newTotalPrice);
                    } else {
                        // For non-hotel items, add to existing total
                        cartItem.setTotalPrice(cartItem.getTotalPrice() + totalPrice);
                    }

                    itemFound = true;
                    break;
                }
            }

            // If item not found in cart, create new item
            if (!itemFound) {
                CartItem newItem = new CartItem();
                newItem.setItemId(itemId);
                newItem.setItemName(itemName);
                newItem.setQuantity(quantity);
                newItem.setPrice(price);
                newItem.setBookingType(bookingType);
                newItem.setTotalPrice(totalPrice); // This is the key fix!

                // Set hotel-specific fields
                if ("hotel".equalsIgnoreCase(bookingType)) {
                    newItem.setChildQty(childQty);
                    newItem.setNights(nights);
                    newItem.setLocation(location);
                }

                cart.add(newItem);
            }

            // Update cart in session
            session.setAttribute("cart", cart);
            
            // Calculate and store booking summary
            int totalItems = 0;
            double grandTotal = 0.0;
            
            for (CartItem item : cart) {
                totalItems += item.getQuantity();
                if ("hotel".equalsIgnoreCase(item.getBookingType())) {
                    totalItems += item.getChildQty(); // Add children to total count
                }
                grandTotal += item.getTotalPrice();
            }
            
            session.setAttribute("bookingItems", totalItems);
            session.setAttribute("totalAmount", grandTotal);

            // Redirect to cart page
            response.sendRedirect("Cart.jsp");

        } catch (NumberFormatException e) {
            // Handle invalid number format
            e.printStackTrace();
            session.setAttribute("errorMessage", "Invalid input format. Please check your entries.");
            response.sendRedirect("error.jsp?type=input");
        } catch (Exception e) {
            // Handle any other errors
            e.printStackTrace();
            session.setAttribute("errorMessage", "An error occurred while adding item to cart.");
            response.sendRedirect("error.jsp?type=system");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to POST
        response.sendRedirect("index.jsp");
    }
}
