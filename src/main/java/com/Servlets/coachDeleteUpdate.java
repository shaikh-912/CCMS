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

import com.Dao.coachDao;
import com.Entity.Coach;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class coachDeleteUpdate
 */
@WebServlet("/coachDeleteUpdate")
public class coachDeleteUpdate extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		String from=request.getParameter("from");
		HttpSession s=request.getSession();
		Session session=FactoryProvider.getFactory().openSession();
		Transaction tx=session.beginTransaction();
		if(from.equals("coachUpdatefromCoach")) {
			int id=Integer.parseInt(request.getParameter("id"));
			Coach c=session.get(Coach.class, id);
			if(c!=null) {
				
				c.setcEmail(request.getParameter("email"));
				c.setcPassword(request.getParameter("password"));
				c.setcPhone(request.getParameter("phone"));
				c.setcAddress(request.getParameter("address"));
				c.setcGender(request.getParameter("gender"));
				c.setcAge(Integer.parseInt(request.getParameter("age")));
				c.setcSpecialization(request.getParameter("specialization"));
				c.setcExperiences(Integer.parseInt(request.getParameter("experience")));
				
				tx.commit();
				response.sendRedirect("coach.jsp?msg=coachUpdateSuccess");
			}
			
			
			
		}else if(from.equals("adminCoach")) {
			int id=Integer.parseInt(request.getParameter("id"));
			Coach c=session.get(Coach.class, id);
			if(c!=null) {
				
				c.setcEmail(request.getParameter("email"));
				c.setcPassword(request.getParameter("password"));
				c.setcPhone(request.getParameter("phone"));
				c.setcAddress(request.getParameter("address"));
				c.setcGender(request.getParameter("gender"));
				c.setcAge(Integer.parseInt(request.getParameter("age")));
				c.setcSpecialization(request.getParameter("specialization"));
				c.setcExperiences(Integer.parseInt(request.getParameter("experience")));
				
				tx.commit();
				response.sendRedirect("edit.jsp?msg=coachUpdateSuccess");
		}
		
		
		
		
	}else if(from.equals("coachDelete")) {
		int id=Integer.parseInt(request.getParameter("id"));
		coachDao cd=new coachDao(FactoryProvider.getFactory());
		boolean del=cd.deleteCoach(id);
		if(del) {
			response.sendRedirect("edit.jsp?mes=coachDeleted");
		}else {
			response.sendRedirect("edit.jsp?mes=coachDeletedFailed");
		}
	}

	}
}
