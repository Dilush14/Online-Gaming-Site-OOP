package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.model.Player;
import com.oop.service.PlayerService;
import com.oop.service.PlayerServiceImpl;

public class UpdatePlayerServlet extends HttpServlet {
private static final long serialVersionUID = 1L;
	
	public UpdatePlayerServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		response.setContentType("text/html");
		
		// Retrieve parameters
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");

		Player player = new Player();
		player.setId(id);
		player.setName(name);
		player.setGender(gender);
		player.setEmail(email);
		player.setPhoneNumber(phoneNumber);
		
		
		PlayerService playerService = new PlayerServiceImpl();
		playerService.updatePlayer(player);

		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listPlayer.jsp");
		dispatcher.forward(request, response);
	}
}
