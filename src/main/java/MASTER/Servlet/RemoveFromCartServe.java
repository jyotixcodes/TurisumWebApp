package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation class RemoveFromCartServe
 */
@WebServlet("/RemoveFromCartServe")
public class RemoveFromCartServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        String bookingType = request.getParameter("bookingType");

        if (cart != null) {
            cart.removeIf(ci -> ci.getItemId() == itemId && ci.getBookingType().equals(bookingType));
            session.setAttribute("cart", cart);
        }

        response.sendRedirect("Cart.jsp");
    }
}