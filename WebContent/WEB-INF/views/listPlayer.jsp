<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<%@page import = "com.oop.model.Player"%>
<%@page import = "java.util.ArrayList"%>
<%@page import = "com.oop.service.PlayerService"%>
<%@page import = "com.oop.service.PlayerServiceImpl"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/playerList.css" />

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
	
	<div align = "left">
	
		<table border = "1" cellpadding = "12">
		
			<caption><h2>List Of Players</h2></caption>
			
				<tr>
				
					<th>Player ID</th>
					<th>Player Name</th>
					<th>Player Gender</th>
					<th>Player Email</th>
					<th>Player Phone number</th>
					<th>Select</th>
				
				</tr>
				
				<%
					PlayerService playerService = new PlayerServiceImpl();
					ArrayList<Player> arrayList = playerService.getPlayer();
					
					for (Player player : arrayList){
				%>
				
				<tr>
					<td> <%=player.getId() %> </td>
					<td> <%=player.getName() %> </td>
					<td> <%=player.getGender() %> </td>
					<td> <%=player.getEmail() %> </td>
					<td> <%=player.getPhoneNumber() %> </td>
					
					<td>
						<form method="POST" action="GetPlayerServlet">
							<input type="hidden" name="id" value="<%=player.getId()%>"/>
							<input type="submit" value= "Select Player" class="select-button" /> 
						</form>
					</td>
				</tr>
				
				<%
					}
				%>
				
		</table>
		<br><br>
			
			<center><a class="a1" href = "homeView_Player.jsp">Add a Player</a></center>
			<br><br>
	</div>
	<footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Ali Afrash M I, Group 7.1, SLIIT</p>
    </footer>

</body>
</html>