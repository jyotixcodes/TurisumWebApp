package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;
import MASTER.Utilities.ConnectionUtilities;

@WebServlet("/CancelBookingServe")
public class CancelBookingServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null && !cart.isEmpty()) {
            // Delete each booking from database
            try (Connection cn = ConnectionUtilities.getconn()) {
                String sql = "DELETE FROM bookings WHERE item_id = ? AND booking_type = ?";
                PreparedStatement ps = cn.prepareStatement(sql);

                for (CartItem ci : cart) {
                    ps.setInt(1, ci.getItemId());
                    ps.setString(2, ci.getBookingType());
                    ps.executeUpdate();
                }
            } catch (SQLException e) {
                e.printStackTrace();
                // You can add logging or show an error message
            }

            // Clear the cart from session
            cart.clear();
            session.setAttribute("cart", cart);
        }

        // Redirect back to cart page
        response.sendRedirect("Cart.jsp");
    }
}