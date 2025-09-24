package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.Dao.playerDao;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class removePlayer
 */
@WebServlet("/removePlayer")
public class removePlayer extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("pId"));
		playerDao pd=new playerDao(FactoryProvider.getFactory());
		
		boolean del=pd.deletePlayer(id);
		if (del) {
            response.sendRedirect("coach.jsp?success=PlayerRemoved");
        } else {
            response.sendRedirect("coach.jsp?error=DeleteFailed");
        }
		
	}

}
