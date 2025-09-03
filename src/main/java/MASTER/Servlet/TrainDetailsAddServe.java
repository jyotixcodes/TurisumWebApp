package MASTER.Servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.TrainDao;
import MASTER.Dto.TrainDto;

@WebServlet("/TrainDetailsAddServe")
public class TrainDetailsAddServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            String train_name = request.getParameter("train_name");
            String train_no = request.getParameter("train_no");
            String departure = request.getParameter("departure");
            String arrival = request.getParameter("arrival");

            // Get raw Strings from form
            String travelDateStr = request.getParameter("travel_date");
            String departureTimeStr = request.getParameter("departure_time");
            String arrivalTimeStr = request.getParameter("arrival_time");

            // Handle <input type="time"> format (HH:MM -> HH:MM:SS)
            if (departureTimeStr != null && departureTimeStr.length() == 5) {
                departureTimeStr += ":00";
            }
            if (arrivalTimeStr != null && arrivalTimeStr.length() == 5) {
                arrivalTimeStr += ":00";
            }

            // Convert to SQL types
            Date travel_date = Date.valueOf(travelDateStr);  
            Time departure_time = Time.valueOf(departureTimeStr); 
            Time arrival_time = Time.valueOf(arrivalTimeStr);

            // Create DTO object
            TrainDto tdto = new TrainDto();
            tdto.setTrain_name(train_name);
            tdto.setTrain_no(train_no);
            tdto.setDeparture(departure);
            tdto.setArrival(arrival);
            tdto.setTravel_date(travel_date);
            tdto.setDeparture_time(departure_time);
            tdto.setArrival_time(arrival_time);

            // Save in DB using DAO
            TrainDao tdao = new TrainDao();
            tdao.insertData(tdto);

            // Redirect after success
            response.sendRedirect("TrainDetailsAdd.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error processing train details: " + e.getMessage() + "</h3>");
        }
    }
}