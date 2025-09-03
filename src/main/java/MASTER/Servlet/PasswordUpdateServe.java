package MASTER.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import MASTER.Dao.RegisterDao;
import MASTER.Dto.RegisterDto;

/**
 * Servlet implementation class PasswordUpdate
 */
@WebServlet("/PasswordUpdateServe")
public class PasswordUpdateServe extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PasswordUpdateServe() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	
		response.setContentType("text/html");
		String uname=request.getParameter("uname");
		String pass =request.getParameter("pass");

		//System.out.println(fid);
		//System.out.println(price);

		
		RegisterDto rdto=new RegisterDto();
		rdto.setUname(uname);
		rdto.setPass(pass);
		
		RegisterDao rdao=new RegisterDao();
		//fdao.deletData(fdto);
		rdao.updateData(rdto);
		response.sendRedirect("Login.jsp?success=2");
	}

}