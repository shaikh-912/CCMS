package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

import com.Dao.performanceDao;
import com.Dao.playerDao;
import com.Entity.PerformanceTrack;
import com.Entity.Player;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class performanceTrack
 */
@WebServlet("/performanceTrack")
public class performanceTrack extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		
		int id=Integer.parseInt(request.getParameter("id"));
		
		int runs=Integer.parseInt(request.getParameter("runs"));
		int wickets=Integer.parseInt(request.getParameter("wickets"));
		String status=request.getParameter("status");
		
		performanceDao pd=new performanceDao(FactoryProvider.getFactory());
		PerformanceTrack pt=new PerformanceTrack();
		playerDao playerdao=new playerDao(FactoryProvider.getFactory());
		Player player=playerdao.getPlayerById(id);
//		out.print(player.getPid());
		pt.setTotalRul(runs);
		pt.setTotalWicket(wickets);
		pt.setPerformanceStatus(status);
		pt.setPlayer(player);
		
		boolean save=pd.savePerformance(pt);
		HttpSession s=request.getSession();
		if(save) {
			response.sendRedirect("coach.jsp?mes=performanceAddSuccessfull");
			s.setAttribute("performance", pt);
		}else {
			response.sendRedirect("coach.jsp?mes=performanceAddFailed");
		}
	}

}
