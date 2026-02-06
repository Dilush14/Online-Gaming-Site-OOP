package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.service.PlayerService;
import com.oop.service.PlayerServiceImpl;
import com.oop.model.Player;

public class GetPlayerServlet extends HttpServlet {
private static final long serialVersionUID = 1L;
	
	public GetPlayerServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

 		String playerID = request.getParameter("id");			
		PlayerService playerService = new PlayerServiceImpl();
		Player player = playerService.getPlayerByID(playerID);

		request.setAttribute("player", player);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/getPlayer.jsp");
		dispatcher.forward(request, response);
	}
}
