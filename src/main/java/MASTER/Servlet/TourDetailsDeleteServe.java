package MASTER.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import MASTER.Dao.TourDao;

/**
 * Servlet for handling tour package deletion
 * Maps to /TourDetailsDeleteServe URL pattern
 */
@WebServlet("/TourDetailsDeleteServe")
public class TourDetailsDeleteServe extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    /**
     * Handles GET requests - processes tour deletion by ID
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession();
        
        try {
            // Get tour ID from request parameter
            String idStr = request.getParameter("id");
            
            // Validate ID parameter
            if (idStr == null || idStr.trim().isEmpty()) {
                System.err.println("Delete tour failed: Missing ID parameter");
                session.setAttribute("errorMessage", "Tour ID is required for deletion");
                response.sendRedirect("TourDetails.jsp?success=0&error=missing_id");
                return;
            }

            // Parse ID to integer
            int tourId;
            try {
                tourId = Integer.parseInt(idStr.trim());
            } catch (NumberFormatException e) {
                System.err.println("Delete tour failed: Invalid ID format - " + idStr);
                session.setAttribute("errorMessage", "Invalid tour ID format");
                response.sendRedirect("TourDetails.jsp?success=0&error=invalid_id");
                return;
            }

            // Validate ID is positive
            if (tourId <= 0) {
                System.err.println("Delete tour failed: Invalid ID value - " + tourId);
                session.setAttribute("errorMessage", "Tour ID must be a positive number");
                response.sendRedirect("TourDetails.jsp?success=0&error=invalid_id");
                return;
            }

            // Perform deletion using DAO
            TourDao tourDao = new TourDao();
            boolean deleted = tourDao.deleteTourById(tourId);

            if (deleted) {
                // Log successful deletion
                System.out.println("Tour package deleted successfully: ID " + tourId);
                
                // Set success message
                session.setAttribute("successMessage", "Tour package deleted successfully");
                
                // Redirect to tour list with success
                response.sendRedirect("TourDetails.jsp?success=1&action=delete");
                
            } else {
                // Log deletion failure
                System.err.println("Delete tour failed: Tour not found - ID " + tourId);
                
                // Set error message
                session.setAttribute("errorMessage", "Tour package not found or could not be deleted");
                
                // Redirect with error
                response.sendRedirect("TourDetails.jsp?success=0&error=not_found");
            }

        } catch (Exception e) {
            // Log the exception
            System.err.println("Exception in TourDetailsDeleteServlet: " + e.getMessage());
            e.printStackTrace();
            
            // Set error message in session
            session.setAttribute("errorMessage", "An unexpected error occurred during deletion: " + e.getMessage());
            
            // Redirect with server error
            response.sendRedirect("TourDetails.jsp?success=0&error=server_error");
        }
    }

    /**
     * Handles POST requests - same as GET for deletion
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    /**
     * Get servlet info
     */
    @Override
    public String getServletInfo() {
        return "Servlet for deleting tour packages from the system";
    }
}
