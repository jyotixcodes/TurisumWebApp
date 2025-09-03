package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import MASTER.Dao.RegisterDao;

/**
 * Servlet implementation class LoginServe
 */
@WebServlet("/LoginServe")
public class LoginServe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String uname = request.getParameter("uname");
        String pass = request.getParameter("pass");
        
        RegisterDao rdao = new RegisterDao();
        boolean flag = rdao.checkLogin(uname, pass);
        System.out.println("Login status: " + flag);
        
        HttpSession session = request.getSession(); // ✅ Create/get session
        
        if (uname.equals("admin") && pass.equals("admin")) {
            session.setAttribute("uname", "admin"); // ✅ store uname in session
            response.sendRedirect("Admin.jsp");
        } else {
            if (flag == true) {
                session.setAttribute("uname", uname); // ✅ store uname in session
                response.sendRedirect("Client.jsp");
            } else {
                response.sendRedirect("error.jsp");
            }
        }
    }
}