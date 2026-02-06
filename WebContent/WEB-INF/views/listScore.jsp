<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<%@page import = "com.oop.model.Score"%>
<%@page import = "java.util.ArrayList"%>
<%@page import = "com.oop.service.ScoreService"%>
<%@page import = "com.oop.service.ScoreServiceImpl"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/ScoreList.css" />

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
	<h3>List Of Scores</h3>
	
	<br><br>
	
	<div align = "left">
	
		<table border = "1" cellpadding = "12">
			
			<a class="a1" href = "homeView_Score.jsp">Add a Score</a>
			
				<tr>
				
					<th>Score ID</th>
					<th>Game ID</th>
					<th>User ID</th>
					<th>Score</th>
					<th>Date</th>
					<th>Select</th>
				
				</tr>
				
				<%
					ScoreService scoreService = new ScoreServiceImpl();
					ArrayList<Score> arrayList = scoreService.getScore();
					
					for (Score score : arrayList){
				%>
				
				<tr>
					<td> <%=score.getId() %> </td>
					<td> <%=score.getGame_id() %> </td>
					<td> <%=score.getUser_id() %> </td>
					<td> <%=score.getScore() %> </td>
					<td> <%=score.getDate() %> </td>
					
					<td>
						<form method="POST" action="GetScoreServlet">
							<input type="hidden" name="id" value="<%=score.getId()%>"/>
							<input type="submit" value= "Select Score" class="select-button" /> 
						</form>
					</td>
				</tr>
				
				<%
					}
				%>
				
		</table>
	
	</div>

	<footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Ahsan R M, Group 7.1, SLIIT</p>
    </footer>
</body>
</html>