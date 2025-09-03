package MASTER.Servlet;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.HotelDao;
import MASTER.Dto.HotelDto;

@WebServlet("/HotelDetailsAddServe")
public class HotelDetailsAddServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        try {
            // Read form parameters
            String hotelName = request.getParameter("hotel_name");
            String location = request.getParameter("location");
            BigDecimal pricePerNight = new BigDecimal(request.getParameter("price_per_night"));
            String contactNumber = request.getParameter("contact_number");
            String email = request.getParameter("email");
            int capacityAdults = Integer.parseInt(request.getParameter("capacity_adults"));
            int capacityChildren = Integer.parseInt(request.getParameter("capacity_children"));
            int rating = Integer.parseInt(request.getParameter("rating"));

            // Create DTO and set values
            HotelDto hdto = new HotelDto();
            hdto.setHotel_name(hotelName);
            hdto.setLocation(location);
            hdto.setPrice_per_night(pricePerNight);
            hdto.setContact_number(contactNumber);
            hdto.setEmail(email);
            hdto.setCapacity_adults(capacityAdults);
            hdto.setCapacity_children(capacityChildren);

            // Call DAO to insert data
            HotelDao dao = new HotelDao();
            dao.insertData(hdto);

            // Redirect or send success message
            response.sendRedirect("HotelDetailsAdd.jsp?success=1"); // or any success page
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error adding hotel: " + e.getMessage());
        }
    }

    // Optional: handle GET request to redirect to form page
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("HotelDetailsAdd.jsp"); // page with hotel add form
    }
}