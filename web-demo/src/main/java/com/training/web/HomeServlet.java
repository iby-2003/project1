package com.training.web;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class HomeServlet
 */
//@WebServlet("/home")
public class HomeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public HomeServlet() {
        super();
        // TODO Auto-generated constructor stub
    }
    String name;
    String pass;

    public void init() {
    	name= "Doremi";
    	pass= "1234";
   
    }
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		//RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		System.out.println("Username: "+ username);
		request.setAttribute("username", username);
		System.out.println("password: "+ password);
		request.setAttribute("password", password);
		//rd.forward(request,response);
		
		
		
		
		if (username.equals(name) && password.equals(pass)) {
			RequestDispatcher sucess = request.getRequestDispatcher("sucess.jsp");
			sucess.forward(request,response);
		}
		else {
			RequestDispatcher fail = request.getRequestDispatcher("fail.jsp");
			fail.forward(request,response);
		}
		
		//response.getWriter().append("<html><head><body>")
		//					.append("<h1>This response is from servlet</h1>")
		//					.append("</body></head></html>");
							
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
