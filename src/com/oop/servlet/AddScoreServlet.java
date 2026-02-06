package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.model.Score;
import com.oop.service.ScoreService;
import com.oop.service.ScoreServiceImpl;

public class AddScoreServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	public AddScoreServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

		Score score = new Score();
		
		score.setId(request.getParameter("id"));
		score.setGame_id(request.getParameter("game_id"));
		score.setUser_id(request.getParameter("user_id"));
		score.setScore(request.getParameter("score"));
		score.setDate(request.getParameter("date"));

		ScoreService scoreService = new ScoreServiceImpl();
		scoreService.addScore(score);

		request.setAttribute("score", score);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listScore.jsp");
		dispatcher.forward(request, response);
	}
}