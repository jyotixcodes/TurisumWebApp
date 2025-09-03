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

@WebServlet("/FlightDetailsDeleteServe")
public class FlightDetailsDeleteServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            // ✅ Get parameters
            String origin = request.getParameter("origin");
            String destination = request.getParameter("destination");
            String dateStr = request.getParameter("flightDate");
            String takeoffStr = request.getParameter("takeoff_time");
            String flightNo = request.getParameter("flight_no");

            // ✅ Convert to SQL types
            Date flightDate = Date.valueOf(dateStr);
            Time takeoffTime = Time.valueOf(takeoffStr + ":00"); // convert HH:mm to HH:mm:ss

            // ✅ Prepare DTO
            FlightDto fdto = new FlightDto();
            fdto.setOrigin(origin);
            fdto.setDestination(destination);
            fdto.setFlight_date(flightDate);
            fdto.setTakeoff_time(takeoffTime);
            fdto.setFlight_no(flightNo);

         // ✅ Call DAO with flightNo only
            FlightDao fdao = new FlightDao();
            fdao.deleteDataByFlightNo(flightNo);
            // ✅ Redirect with status
            response.sendRedirect("FlightDetailsDelete.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("DeleteFlight.jsp?success=3");
        }
    }
}