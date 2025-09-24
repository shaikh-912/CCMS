package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.Dao.playerDao;
import com.Entity.Coach;
import com.Entity.Player;
import com.Factory.FactoryProvider;

@WebServlet("/playerDeleteUpdate")
public class playerDeleteUpdate extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		
		String type=request.getParameter("type");
		

        Session session = FactoryProvider.getFactory().openSession();
        Transaction tx = session.beginTransaction();
		if(type.equals("updatePlayer")) {			
			int id=Integer.parseInt(request.getParameter("id"));
		    Player player = session.get(Player.class, id);

		    if (player != null) {
		        player.setpName(request.getParameter("name"));
		        player.setpEmail(request.getParameter("email"));
		        player.setpPassword(request.getParameter("password"));
		        player.setpPhone(request.getParameter("phone"));
		        player.setpAddress(request.getParameter("address"));
		        player.setpGender(request.getParameter("gender"));
		        player.setpRole(request.getParameter("role"));
		        player.setpAge(Integer.parseInt(request.getParameter("age")));

		        // coach may be optional
		        String coachIdStr = request.getParameter("coachId");
		        if (coachIdStr != null && !coachIdStr.isEmpty()) {
		            int coachId = Integer.parseInt(coachIdStr);
		            Coach coach = session.get(Coach.class, coachId);
		            player.setCoach(coach);  // assign coach if valid
		        }

		        tx.commit();
		        response.sendRedirect("edit.jsp?msg=Player Updated");
		    } else {
		        tx.rollback();
		        response.sendRedirect("edit.jsp?error=Player Not Found");
		    }

		} else if(type.equals("deletePlayer")) {
			int id=Integer.parseInt(request.getParameter("id"));
			playerDao pd=new playerDao(FactoryProvider.getFactory());
			boolean del=pd.deletePlayer(id);
			if(del) {
				 response.sendRedirect("edit.jsp?msg=Player Deleted");
			}else {
				response.sendRedirect("edit.jsp?error=Player Not Found");
			}
		}else if(type.equals("updateFromPlayer")) {
			int id=Integer.parseInt(request.getParameter("id"));
		    Player player = session.get(Player.class, id);
		    if (player != null) {
		        player.setpName(request.getParameter("name"));
		        player.setpEmail(request.getParameter("email"));
		        player.setpPassword(request.getParameter("password"));
		        player.setpPhone(request.getParameter("phone"));
		        player.setpAddress(request.getParameter("address"));
		        player.setpGender(request.getParameter("gender"));
		        player.setpRole(request.getParameter("role"));
		        player.setpAge(Integer.parseInt(request.getParameter("age")));
		        
		        tx.commit();
		        response.sendRedirect("player.jsp?mes=PlayerEditSuccess");
		}}
            	
            
			
		}
	}



