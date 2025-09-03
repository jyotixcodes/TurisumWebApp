package MASTER.Servlet;

import MASTER.Model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/FoodBookingServe")
public class FoodBookingServe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        int foodId = Integer.parseInt(request.getParameter("foodId"));
        double price = Double.parseDouble(request.getParameter("price"));
        String mealType = request.getParameter("mealType");
        String foodType = request.getParameter("foodType");
        String cuisineType = request.getParameter("cuisineType");

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        CartItem item = new CartItem();
        item.setItemId(foodId);
        item.setItemName(mealType + " - " + foodType + " (" + cuisineType + ")");
        item.setQuantity(0);
        item.setPrice(price);
        item.setBookingType("food");

        cart.add(item);
        session.setAttribute("cart", cart);

        // Redirect to booking page
        response.sendRedirect("FoodBooking.jsp");
    }
}