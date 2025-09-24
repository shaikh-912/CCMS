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
import org.hibernate.Transaction;

import com.Dao.traningDao;
import com.Entity.Coach;
import com.Entity.Traning;
import com.Factory.FactoryProvider;

@WebServlet("/updateTraning")
public class updateTraning extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		PrintWriter out=response.getWriter();
		
		HttpSession session=request.getSession();
		Coach coach=(Coach)session.getAttribute("current-coach");
		
		if(coach==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		String date=request.getParameter("date");
		String time=request.getParameter("time");
		String focus=request.getParameter("focus");
		
		out.print(coach.getcId());
		Traning t=new Traning(date,time,focus);
		t.setCoach(coach);
		traningDao td=new traningDao(FactoryProvider.getFactory());
		boolean save=td.saveTraning(t);
		
		if(save) {
			response.sendRedirect("coach.jsp?msg=updated");
		}else {
			response.sendRedirect("coach.jsp?msg=failed");
		}
		
		
		
	}
	

}
