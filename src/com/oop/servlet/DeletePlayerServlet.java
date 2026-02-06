package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.service.PlayerService;
import com.oop.service.PlayerServiceImpl;

public class DeletePlayerServlet extends HttpServlet {
private static final long serialVersionUID = 1871871796669342804L;
	
	public DeletePlayerServlet() {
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
		playerService.removePlayer(playerID);

		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listPlayer.jsp");
		dispatcher.forward(request, response);
	}
}
