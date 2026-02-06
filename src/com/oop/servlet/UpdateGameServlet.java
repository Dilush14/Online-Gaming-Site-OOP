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

public class UpdateGameServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public UpdateGameServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        // Retrieve parameters
        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String type = request.getParameter("type");
        String yearStr = request.getParameter("year");
        String priceStr = request.getParameter("price");

        // Server-side validation
        StringBuilder error = new StringBuilder();
        if (id == null || id.trim().isEmpty()) {
            error.append("Game ID is required.<br>");
        }
        if (title == null || title.trim().isEmpty()) {
            error.append("Title is required.<br>");
        }
        if (description == null || description.trim().isEmpty()) {
            error.append("Description is required.<br>");
        }
        if (type == null || type.trim().isEmpty()) {
            error.append("Game type is required.<br>");
        }
        int year = 0;
        try {
            year = Integer.parseInt(yearStr);
            if (year < 1900 || year > 2025) {
                error.append("Year must be between 1900 and 2025.<br>");
            }
        } catch (NumberFormatException e) {
            error.append("Year must be a valid number.<br>");
        }
        double price = 0.0;
        try {
            price = Double.parseDouble(priceStr);
            if (price < 0) {
                error.append("Price cannot be negative.<br>");
            }
        } catch (NumberFormatException e) {
            error.append("Price must be a valid number.<br>");
        }

        if (error.length() > 0) {
            // Validation failed, forward back to GetGame.jsp with errors
            request.setAttribute("error", error.toString());
            Game game = new Game(id, title, description, type, year, price);
            request.setAttribute("game", game);
            RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/GetGame.jsp");
            dispatcher.forward(request, response);
            return;
        }

        // Create and update game
        Game game = new Game();
        game.setId(id);
        game.setTitle(title);
        game.setDescription(description);
        game.setType(type);
        game.setYear(year);
        game.setPrice(price);

        GameService gameService = new GameServiceImpl();
        gameService.updateGame(game);

        // Forward to the game list
        RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/ListGame.jsp");
        dispatcher.forward(request, response);
    }
}