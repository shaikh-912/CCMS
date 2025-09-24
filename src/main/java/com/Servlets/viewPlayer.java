package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.Dao.playerDao;
import com.Entity.Player;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class viewPlayer
 */
@WebServlet("/viewPlayer")
public class viewPlayer extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		        
		        int pid = Integer.parseInt(request.getParameter("pId"));
		        playerDao pd = new playerDao(FactoryProvider.getFactory());
		        Player player = pd.getPlayerById(pid);

		        if (player != null) {
		            request.setAttribute("player", player);
		            request.getRequestDispatcher("components/view_player.jsp").forward(request, response);
		        } else {
		            response.sendRedirect("coach.jsp?error=PlayerNotFound");
		        }
		    }
		

	

	
	

}
