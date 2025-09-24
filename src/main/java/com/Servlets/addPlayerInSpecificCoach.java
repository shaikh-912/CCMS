package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.Dao.playerDao;
import com.Entity.Coach;
import com.Entity.Player;
import com.Factory.FactoryProvider;

/**
 * Servlet implementation class addPlayerInSpecificCoach
 */
@WebServlet("/addPlayerInSpecificCoach")
public class addPlayerInSpecificCoach extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
            // Get form data
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String gender = request.getParameter("gender");
            int age = Integer.parseInt(request.getParameter("age"));
            String role = request.getParameter("role");

            // Get the logged-in coach from session
            HttpSession session = request.getSession();
            Coach coach = (Coach) session.getAttribute("current-coach");
            if (coach == null) {
                session.setAttribute("log_error", "Please login first!");
                response.sendRedirect("login.jsp");
                return;
            }

            // Create new Player object
            Player player = new Player();
            player.setpName(name);
            player.setpEmail(email);
            player.setpPassword(password);
            player.setpPhone(phone);
            player.setpAddress(address);
            player.setpGender(gender);
            player.setpAge(age);
            player.setpRole(role);

            
            player.setCoach(coach);

            
            playerDao dao = new playerDao(FactoryProvider.getFactory());
            boolean added = dao.addPlayer(player);

            if (added) {
                response.sendRedirect("coach.jsp?mes=Player added successfully!");
            } else {
                response.sendRedirect("coach.jsp?mes=Player added Failed!");
            }

            
            response.sendRedirect("coach.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("coach.jsp?msg=Error+occurred");
        }
	}

}
