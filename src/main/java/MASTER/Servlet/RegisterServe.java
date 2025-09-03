package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.RegisterDao;
import MASTER.Dto.RegisterDto;

@WebServlet("/RegisterServe")
public class RegisterServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html");

        try {
            // Get form parameters
            String uname = request.getParameter("uname");
            String fname = request.getParameter("fname");
            String lname = request.getParameter("lname");
            String uemail = request.getParameter("uemail");
            String pnumber = request.getParameter("pnumber");  // Keep as String
            String pass = request.getParameter("pass");

            // Create DTO object
            RegisterDto rdto = new RegisterDto();
            rdto.setUname(uname);
            rdto.setFname(fname);
            rdto.setLname(lname);
            rdto.setUemail(uemail);
            rdto.setPnumber(pnumber);  // Now String
            rdto.setPass(pass);

            // Save to database
            RegisterDao rdao = new RegisterDao();
            rdao.insertData(rdto);

            // Redirect to login page with success message
            response.sendRedirect("Login.jsp?success=1");
            
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect to register page with error message
            response.sendRedirect("Register.jsp?error=1");
        }
    }
}
