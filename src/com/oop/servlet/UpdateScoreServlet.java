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

public class UpdateScoreServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

    public UpdateScoreServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response); // Handle GET the same as POST
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        // Retrieve parameters
        String idN = request.getParameter("id");
        String game_idN = request.getParameter("game_id");
        String user_idN = request.getParameter("user_id");
        String scoreN = request.getParameter("score");
        String dateN = request.getParameter("date");

        // Create Score object with updated values
        Score score = new Score();
        score.setId(idN);
        score.setGame_id(game_idN);
        score.setUser_id(user_idN);
        score.setScore(scoreN);
        score.setDate(dateN);

        // Use ScoreService to update
        ScoreService scoreService = new ScoreServiceImpl();
        scoreService.updateScore(score);

        // Forward to the score list
        RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listScore.jsp");
        dispatcher.forward(request, response);
    }
}