<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Game"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.oop.service.GameService"%>
<%@page import="com.oop.service.GameServiceImpl"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<script>
window.onload = function() {
    <% if (request.getAttribute("success") != null) { %>
        alert("<%= request.getAttribute("success") %>");
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
        alert("<%= request.getAttribute("error").toString().replace("\n", "\\n") %>");
    <% } %>
};
</script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/GameList.css" />
<title>Online Gaming Site</title>
</head>
<body>
	<header>
        <div class="header-content">
            <!-- Home button with hamburger icon -->
            <a href="index.jsp" class="home-button">
                <span class="hamburger-icon">
                    <span></span>
                    <span></span>
                    <span></span>
                </span>
            </a>
            <h1>Online Gaming Site</h1>
            <nav class="navbar">
                <ul>
                    <li><a href="homeView_Game.jsp">Game</a></li>
                    <li><a href="homeView_Score.jsp">Score</a></li>
                    <li><a href="homeView_Player.jsp">Player</a></li>
                    <li><a href="homeView_Report.jsp">Report</a></li>
                </ul>
            </nav>
            <div class="header-date">
                <%= new java.text.SimpleDateFormat("EEEE, MMMM d, yyyy").format(new java.util.Date()) %>
            </div>
            <% if (session.getAttribute("username") != null) { %>
                <a href="LogoutServlet" class="logout-link">Logout</a>
            <% } %>
        </div>
    </header>
    <br><br>
    <div align="left">
        <table border="1" cellpadding="12">
            <caption><h2>List Of Games</h2></caption>
            <tr>
                <th>Game ID</th>
                <th>Game Title</th>
                <th>Description</th>
                <th>Game Type</th>
                <th>Released Year</th>
                <th>Price of Game</th>
                <th>Select</th>
            </tr>
            <%
                GameService gameService = new GameServiceImpl();
                ArrayList<Game> arrayList = gameService.getGame();
                for (Game game : arrayList) {
            %>
            <tr>
                <td><%=game.getId()%></td>
                <td><%=game.getTitle()%></td>
                <td><%=game.getDescription()%></td>
                <td><%=game.getType()%></td>
                <td><%=game.getYear()%></td>
                <td><%=String.format("%.2f", game.getPrice())%></td>
                <td>
                    <form method="POST" action="GetGameServlet">
                        <input type="hidden" name="id" value="<%=game.getId()%>"/>
                        <input type="submit" value="Select Game" class="select-button" /> 
                    </form>
                </td>
            </tr>
            <%
                }
            %>
        </table>
        <br><br>
            <a href="homeView_Game.jsp">Add a Game</a>
        <br><br>
    </div>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Dilushgaran S, Group 8.2, SLIIT</p>
    </footer>
</body>
</html>