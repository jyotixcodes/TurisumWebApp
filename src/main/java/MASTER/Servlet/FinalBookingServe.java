package MASTER.Servlet;

import MASTER.Dao.BookingDao;
import MASTER.Model.CartItem;
import MASTER.Utilities.ConnectionUtilities; // ✅ Needed for DB connection
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet("/FinalBookingServe")
public class FinalBookingServe extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String uname = (String) session.getAttribute("uname");
        
        if (uname == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        // Get cart from session
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("errorMessage", "Your cart is empty!");
            response.sendRedirect("Cart.jsp");
            return;
        }
        
        // ✅ Initialize with defaults
        String customerName = "Guest Customer";
        String email = "guest@example.com";
        String phone = "000-000-0000";

        // ✅ Fetch from register table (if exists)
        try (Connection conn = ConnectionUtilities.getconn();
             PreparedStatement ps = conn.prepareStatement(
                 "SELECT FNAME, LNAME, UEMAIL, PNUMBER FROM register WHERE UNAME = ?")) {
            
            ps.setString(1, uname);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String fname = rs.getString("FNAME");
                    String lname = rs.getString("LNAME");
                    customerName = (fname != null ? fname : "") + " " + (lname != null ? lname : "");
                    email = rs.getString("UEMAIL");
                    phone = rs.getString("PNUMBER");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // ✅ Set into session (so Payment.jsp can use them)
        session.setAttribute("customerName", customerName.trim());
        session.setAttribute("email", email);
        session.setAttribute("phone", phone);
        
        BookingDao bookingDAO = new BookingDao();
        
        try {
            // Process all bookings in a transaction
            boolean success = bookingDAO.processMultipleBookings(cart, uname, customerName, email, phone);
            
            if (success) {
                // ✅ Keep cart details in session for Payment.jsp
                double totalAmount = calculateTotalAmount(cart);
                session.setAttribute("totalAmount", totalAmount);
                session.setAttribute("bookingItems", cart.size());
                session.setAttribute("cartData", cart); // ✅ Full cart list
                
                // Redirect to payment page
                response.sendRedirect("Payment.jsp");
            } else {
                session.setAttribute("errorMessage", "Failed to process booking. Please try again.");
                response.sendRedirect("Cart.jsp");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Database error: " + e.getMessage());
            response.sendRedirect("Cart.jsp");
        }
    }
    
    private double calculateTotalAmount(List<CartItem> cart) {
        double total = 0;
        for (CartItem item : cart) {
            total += item.getTotalPrice();
        }
        return total;
    }
}