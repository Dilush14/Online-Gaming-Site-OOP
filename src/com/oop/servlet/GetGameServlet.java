package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.model.Game;
import com.oop.service.GameService;
import com.oop.service.GameServiceImpl;

public class GetGameServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
	
	public GetGameServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		response.setContentType("text/html");

 		String gameID = request.getParameter("id");			
		GameService gameService = new GameServiceImpl();
		Game game = gameService.getGameByID(gameID);

		request.setAttribute("game", game);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/GetGame.jsp");
		dispatcher.forward(request, response);
	}
}