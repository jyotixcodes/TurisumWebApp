package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.HotelDao;

@WebServlet("/HotelDetailsDeleteServe")
public class HotelDetailsDeleteServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            // Read parameters
            String hotelName = request.getParameter("hotel_name");
            String location = request.getParameter("location");

            // Call DAO to delete data
            HotelDao dao = new HotelDao();
            int rowsDeleted = dao.deleteDataByHotelName(hotelName, location);

            if (rowsDeleted > 0) {
                response.sendRedirect("HotelDetailsDelete.jsp?success=1"); 
            } else {
                response.sendRedirect("HotelDetailsDelete.jsp?error=1"); 
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error deleting hotel: " + e.getMessage());
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("HotelDetailsDelete.jsp"); // page with delete form
    }
}