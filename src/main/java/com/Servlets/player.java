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
import com.Entity.Player;
import com.Factory.FactoryProvider;

@WebServlet("/player")
public class player extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String phone=request.getParameter("phone");
		String address=request.getParameter("address");
		String gender=request.getParameter("gender");
		int age=Integer.parseInt(request.getParameter("age"));
		String role=request.getParameter("role");
		int id=Integer.parseInt(request.getParameter("cid"));
		
		
		Player p=new Player(name,email,password,phone,address,gender,role,age);
		coachDao cd=new coachDao(FactoryProvider.getFactory());
		Coach  c=cd.getCoachById(id);
		p.setCoach(c);
		Session session=FactoryProvider.getFactory().openSession();
		Transaction tx=session.beginTransaction();
		HttpSession hs=request.getSession();
		try {
			session.save(p);
			tx.commit();
			
			hs.setAttribute("player_mes", "PLAYER ADDED SUCCESSFYLLY ! ");
			response.sendRedirect("admin.jsp");
			return;
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
			hs.setAttribute("player_mes", "PLAYER ENTER DATA ! ");
		}
		
		
		
		
		
	}

}
