package MASTER.Servlet;

import java.io.IOException;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import MASTER.Dao.TourDao;
import MASTER.Dto.TourDto;

@WebServlet("/TourDetailsAddServe")
public class TourDetailsAddServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("AddTour.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();

        try {
            // Extract form parameters
            String name = request.getParameter("name");
            String durationStr = request.getParameter("duration");
            String priceStr = request.getParameter("price");
            String description = request.getParameter("description");
            String location = request.getParameter("location");
            String imageUrl = request.getParameter("imageUrl");
            String category = request.getParameter("category");
            String maxCapacityStr = request.getParameter("maxCapacity");

            // Validate required fields
            if (name == null || name.trim().isEmpty() ||
                durationStr == null || durationStr.trim().isEmpty() ||
                priceStr == null || priceStr.trim().isEmpty()) {
                
                System.out.println("❌ Missing required fields");
                response.sendRedirect("AddTour.jsp?success=0&error=missing_fields");
                return;
            }

            // Parse numeric values with error handling
            int duration;
            double price;
            int maxCapacity = 20; // Default capacity

            try {
                duration = Integer.parseInt(durationStr.trim());
                price = Double.parseDouble(priceStr.trim());
                
                if (maxCapacityStr != null && !maxCapacityStr.trim().isEmpty()) {
                    maxCapacity = Integer.parseInt(maxCapacityStr.trim());
                }

                // Validate numeric ranges
                if (duration <= 0) {
                    System.out.println("❌ Invalid duration: " + duration);
                    response.sendRedirect("AddTour.jsp?success=0&error=invalid_duration");
                    return;
                }

                if (price < 0) {
                    System.out.println("❌ Invalid price: " + price);
                    response.sendRedirect("AddTour.jsp?success=0&error=invalid_price");
                    return;
                }

            } catch (NumberFormatException e) {
                System.err.println("❌ Number format error: " + e.getMessage());
                response.sendRedirect("AddTour.jsp?success=0&error=invalid_number");
                return;
            }

            // Create TourDto object
            TourDto tourDto = new TourDto();
            tourDto.setName(name.trim());
            tourDto.setDuration(duration);
            tourDto.setPrice(price);
            tourDto.setDescription(description != null ? description.trim() : "");
            tourDto.setLocation(location != null ? location.trim() : "");
            tourDto.setImageUrl(imageUrl != null ? imageUrl.trim() : "");
            tourDto.setCategory(category != null ? category.trim() : "General");
            tourDto.setMaxCapacity(maxCapacity);
            tourDto.setActive(true);
            tourDto.setCreatedDate(new Timestamp(System.currentTimeMillis()));

            // Debug output
            System.out.println("📝 Attempting to insert tour: " + name);
            System.out.println("   Duration: " + duration + " days");
            System.out.println("   Price: ₹" + price);

            // Insert tour using DAO
            TourDao tourDao = new TourDao();
            boolean success = tourDao.insertTour(tourDto);

            if (success) {
                System.out.println("✅ Tour package added successfully: " + name);
                session.setAttribute("successMessage", "Tour package '" + name + "' added successfully!");
                response.sendRedirect("TourDetails.jsp?success=1");
            } else {
                System.err.println("❌ Failed to add tour package: " + name);
                response.sendRedirect("AddTour.jsp?success=0&error=database_error");
            }

        } catch (Exception e) {
            System.err.println("❌ Exception in TourDetailsAddServlet: " + e.getMessage());
            e.printStackTrace();
            session.setAttribute("errorMessage", "An unexpected error occurred: " + e.getMessage());
            response.sendRedirect("AddTour.jsp?success=0&error=server_error");
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet for adding tour packages to the system";
    }
}
