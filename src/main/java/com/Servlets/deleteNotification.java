package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.Entity.Notification;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class deleteNotification
 */
@WebServlet("/deleteNotification")
public class deleteNotification extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("id"));
		
		Session s=FactoryProvider.getFactory().openSession();
		Notification notification=s.get(Notification.class,id);
		Transaction tx=s.beginTransaction();
		try {
			s.delete(notification);
			tx.commit();
			response.sendRedirect("coach.jsp?msg=deletedSuccess");
			return;
			
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
		}
	}

	
}
