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

@WebServlet("/TrainDetailsDeleteServe")
public class TrainDetailsDeleteServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
        	// ✅ Get parameters
        	String departure = request.getParameter("departure");
        	String arrival = request.getParameter("arrival");
        	String dateStr = request.getParameter("travelDate");
        	String departureStr = request.getParameter("departure_time");
        	String trainNo = request.getParameter("train_no");

        	// ✅ Convert to SQL types
        	Date travelDate = Date.valueOf(dateStr);
        	Time departureTime = Time.valueOf(departureStr + ":00"); // convert HH:mm to HH:mm:ss

            // ✅ Prepare DTO
            TrainDto tdto = new TrainDto();
            tdto.setDeparture(departure);
            tdto.setArrival(arrival);
            tdto.setTravel_date(travelDate);
            tdto.setDeparture_time(departureTime);
            tdto.setTrain_no(trainNo);

            // ✅ Call DAO with trainNo only
            TrainDao fdao = new TrainDao();
            fdao.deleteDataByTrainNo(trainNo);

            // ✅ Redirect with status
            response.sendRedirect("TrainDetailsDelete.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("DeleteTrain.jsp?success=3");
        }
    }
}