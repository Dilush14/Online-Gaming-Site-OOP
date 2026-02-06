package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.service.GameService;
import com.oop.service.GameServiceImpl;

public class DeleteGameServlet extends HttpServlet {

	private static final long serialVersionUID = 1871871796669342804L;
	
	public DeleteGameServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		response.setContentType("text/html");

		String gameID = request.getParameter("id");			
		
		GameService gameService = new GameServiceImpl();
		gameService.removeGame(gameID);

		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/ListGame.jsp");
		dispatcher.forward(request, response);
	}
}