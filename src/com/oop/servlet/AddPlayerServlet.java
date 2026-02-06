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

public class AddPlayerServlet extends HttpServlet {
private static final long serialVersionUID = 1L;
	
	public AddPlayerServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

		Player player = new Player();
		
		player.setId(request.getParameter("id"));
		player.setName(request.getParameter("name"));
		player.setGender(request.getParameter("gender"));
		player.setEmail(request.getParameter("email"));
		player.setPhoneNumber(request.getParameter("phoneNumber"));

		PlayerService playerService = new PlayerServiceImpl();
		playerService.addPlayer(player);

		request.setAttribute("player", player);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listPlayer.jsp");
		dispatcher.forward(request, response);
	}
}
