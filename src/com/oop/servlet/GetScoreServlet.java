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

public class GetScoreServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	public GetScoreServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

 		String scoreID = request.getParameter("id");			
		ScoreService scoreService = new ScoreServiceImpl();
		Score score = scoreService.getScoreByID(scoreID);

		request.setAttribute("score", score);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/getScore.jsp");
		dispatcher.forward(request, response);
	}
}