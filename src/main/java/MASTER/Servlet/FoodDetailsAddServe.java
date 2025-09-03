package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.FoodDao;
import MASTER.Dto.FoodDto;

@WebServlet("/FoodDetailsAddServe")
public class FoodDetailsAddServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            // ✅ Get parameters from form
            String mealType = request.getParameter("mealType");
            String cuisineType = request.getParameter("cuisineType");
            String foodType = request.getParameter("foodType"); // Veg / Non-Veg
            String priceStr = request.getParameter("price");

            double price = 0.0;
            if(priceStr != null && !priceStr.isEmpty()) {
                price = Double.parseDouble(priceStr);
            }

            // ✅ Create DTO
            FoodDto fdto = new FoodDto();
            fdto.setMealType(mealType);
            fdto.setCuisineType(cuisineType);
            fdto.setFoodtype(foodType);
            fdto.setPrice(price);

            // ✅ Call DAO to insert
            FoodDao fdao = new FoodDao();
            fdao.insertData(fdto);

            // ✅ Redirect to add page with success
            response.sendRedirect("FoodDetailsAdd.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("FoodDetailsAdd.jsp?success=0");
        }
    }
}