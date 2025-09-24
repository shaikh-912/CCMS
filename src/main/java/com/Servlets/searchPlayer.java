package com.Servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.hibernate.Session;

import com.Entity.Player;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class searchPlayer
 */
@WebServlet("/searchPlayer")
public class searchPlayer extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id"));
        Session session = FactoryProvider.getFactory().openSession();
        Player player = session.get(Player.class, id);
        session.close();

        if (player != null) {
            request.setAttribute("player", player);
        } else {
            request.setAttribute("error", "No player found with ID " + id);
        }

        RequestDispatcher rd = request.getRequestDispatcher("edit.jsp"); // your JSP page
        rd.forward(request, response);
    }
	}


