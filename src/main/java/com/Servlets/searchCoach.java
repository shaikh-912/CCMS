package com.Servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.hibernate.Session;

import com.Entity.Coach;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class searcyCoach
 */
@WebServlet("/searchCoach")
public class searchCoach extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("id"));
		
		Session session=FactoryProvider.getFactory().openSession();
		Coach coach=session.get(Coach.class, id);
		session.close();
		
		if(coach!=null) {
			request.setAttribute("coach", coach);
		} else {
            request.setAttribute("error", "No Coach found with ID " + id);
        }
		
		RequestDispatcher rd=request.getRequestDispatcher("edit.jsp");
		rd.forward(request, response);
	}

}
