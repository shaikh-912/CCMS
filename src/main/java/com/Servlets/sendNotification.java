package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

import org.hibernate.Session;

import com.Dao.notificationDao;
import com.Entity.Coach;
import com.Entity.Notification;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class sendNotification
 */
@WebServlet("/sendNotification")
public class sendNotification extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		HttpSession hs=request.getSession();
		Coach c=(Coach)hs.getAttribute("current-coach");
		
		if(c==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		
		String notification = request.getParameter("message");
		
		Session s=FactoryProvider.getFactory().openSession();
		
		notificationDao nd=new notificationDao(FactoryProvider.getFactory());
		Notification n=new Notification(notification);
		n.setNCoach(c);
		boolean save=nd.saveNotification(n);
		
		if(save) {
			response.sendRedirect("coach.jsp?mes=savesNotification");
		}else {
			response.sendRedirect("coach.jsp?mes=failedNotification");
		}
		
	}

}
