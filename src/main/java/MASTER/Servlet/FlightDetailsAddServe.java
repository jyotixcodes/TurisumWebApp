package MASTER.Servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.FlightDao;
import MASTER.Dto.FlightDto;

@WebServlet("/FlightDetailsAddServe")
public class FlightDetailsAddServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            String flight_name = request.getParameter("flight_name");
            String flight_no = request.getParameter("flight_no");
            String origin = request.getParameter("origin");
            String destination = request.getParameter("destination");

            // Get raw Strings from form
            String flightDateStr = request.getParameter("flight_date");
            String takeoffTimeStr = request.getParameter("takeoff_time");
            String landingTimeStr = request.getParameter("landing_time");

            // Handle <input type="time"> format (HH:MM -> HH:MM:SS)
            if (takeoffTimeStr != null && takeoffTimeStr.length() == 5) {
                takeoffTimeStr += ":00";
            }
            if (landingTimeStr != null && landingTimeStr.length() == 5) {
                landingTimeStr += ":00";
            }

            // Convert to SQL types
            Date flight_date = Date.valueOf(flightDateStr);  
            Time takeoff_time = Time.valueOf(takeoffTimeStr); 
            Time landing_time = Time.valueOf(landingTimeStr);

            // Create DTO object
            FlightDto fdto = new FlightDto();
            fdto.setFlight_name(flight_name);
            fdto.setFlight_no(flight_no);
            fdto.setOrigin(origin);
            fdto.setDestination(destination);
            fdto.setFlight_date(flight_date);
            fdto.setTakeoff_time(takeoff_time);
            fdto.setLanding_time(landing_time);

            // Save in DB using DAO
            FlightDao fdao = new FlightDao();
            fdao.insertData(fdto);

            // Redirect after success
            response.sendRedirect("FlightDetailsAdd.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error processing flight details: " + e.getMessage() + "</h3>");
        }
    }
}