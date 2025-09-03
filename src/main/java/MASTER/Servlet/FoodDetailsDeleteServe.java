package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import MASTER.Dao.FoodDao;

@WebServlet("/FoodDeleteServe") // ✅ Matches the JSP form action
public class FoodDetailsDeleteServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            String mealType = request.getParameter("mealType");
            String cuisineType = request.getParameter("cuisineType");
            String foodType = request.getParameter("foodType"); // Optional

            FoodDao fdao = new FoodDao();

            // ✅ Correctly pass parameters (mealType, cuisineType, foodType)
            fdao.deleteDataByMealTypeCuisineTypeAndFoodType(mealType, cuisineType, foodType);

            // ✅ Redirect to delete page with success message
            response.sendRedirect("FoodDetailsDelete.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("FoodDetailsDelete.jsp?success=0");
        }
    }
}