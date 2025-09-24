package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

import com.Dao.coachDao;
import com.Dao.playerDao;
import com.Dao.userDao;
import com.Entity.Coach;
import com.Entity.Player;
import com.Entity.user;
import com.Factory.FactoryProvider;

@WebServlet("/login")
public class login extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		
		String userType=request.getParameter("Type");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		
//		out.print(userType);
//		out.print(email);
//		out.print(password);
		userDao ud=new userDao(FactoryProvider.getFactory());
		playerDao pd=new playerDao(FactoryProvider.getFactory());
		coachDao cd=new coachDao(FactoryProvider.getFactory());
		
		user u=ud.getUserByEmailAndPassword(email, password);
		Player p=pd.getPlayerByEmailorPassword(email, password);
		Coach c=cd.getCoachByEmailandPassword(email, password);
		HttpSession session=request.getSession();
		
		
		if(userType.equals("User")) {
			try {
				if(u==null) {
					
					session.setAttribute("login_user", "PLEASE ENTER CORRECT DATA ! ");
					response.sendRedirect("login.jsp");
					return;
				}
				else {
					session.setAttribute("current_user", u);
					if(u.getuType().equals("admin")) {
						response.sendRedirect("admin.jsp");
					}else if(u.getuType().equals("normal")) {
						response.sendRedirect("index.jsp");
					}
				}
			}catch (Exception e) {
				// TODO: handle exception
			}
		}
		else if(userType.equals("Player")) {
			if(p==null) {
				session.setAttribute("login_user", "PLEASE ENTER CORRECT DATA ! ");
				response.sendRedirect("login.jsp");
				return;
				
			}else {
				session.setAttribute("current-player", p);
				response.sendRedirect("player.jsp");
			}
		}
		else if(userType.equals("Coach")) {
			if(c==null) {
				session.setAttribute("login_user", "PLEASE ENTER CORRECT DATA ! ");
				response.sendRedirect("login.jsp");
				return;
				
			}else {
				session.setAttribute("current-coach", c);
				response.sendRedirect("coach.jsp");
			}
		}

	}
}
