<%@page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Score"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/ScoreGet.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    // Get form input values and trim whitespace
    let gameId = document.forms["updateScoreForm"]["game_id"].value.trim();
    let userId = document.forms["updateScoreForm"]["user_id"].value.trim();
    let score = document.forms["updateScoreForm"]["score"].value.trim();
    let date = document.forms["updateScoreForm"]["date"].value.trim();
    
    // Initialize error message
    let error = "";
    
    // Game ID validation: required, alphanumeric, max 10 characters
    if (gameId === "") {
        error += "Game ID is required.\n";
    } else if (!/^[a-zA-Z0-9]{1,10}$/.test(gameId)) {
        error += "Game ID must be alphanumeric and up to 10 characters.\n";
    }
    
    // User ID validation: required, alphanumeric, max 10 characters
    if (userId === "") {
        error += "User ID is required.\n";
    } else if (!/^[a-zA-Z0-9]{1,10}$/.test(userId)) {
        error += "User ID must be alphanumeric and up to 10 characters.\n";
    }
    
   
    if (score === "") {
        error += "Score is required.\n";
    } else if (!/^\d+$/.test(score) || parseInt(score) < 0 || parseInt(score) > 999999) {
        error += "Score must be a positive integer between 0 and 999999.\n";
    }
    
    // Date validation: required, YYYY-MM-DD format
    if (date === "") {
        error += "Date is required.\n";
    } else if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) {
        error += "Date must be in YYYY-MM-DD format (e.g., 2025-05-14).\n";
    } else {
        // Validate date is a real date
        let dateObj = new Date(date);
        let isValidDate = !isNaN(dateObj.getTime()) && date === dateObj.toISOString().split('T')[0];
        if (!isValidDate) {
            error += "Date must be a valid date in YYYY-MM-DD format.\n";
        }
    }
    
    // Display errors if any
    if (error !== "") {
        document.getElementById("errorMessage").innerText = error;
        document.getElementById("errorMessage").style.display = "block";
        return false;
    }
    
    // Hide error message if validation passes
    document.getElementById("errorMessage").style.display = "none";
    return true;
}
</script>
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
    
    <div class="main-content">
        <h2 class="h2">Get Score Page</h2>
        
        <!-- Error message display -->
        <div id="errorMessage" class="error" style="display: none;"></div>
        <% if (request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>
        
        <%
            Score score = (Score) request.getAttribute("score");
        %>
        
        <form name="updateScoreForm" method="post" action="UpdateScoreServlet" onsubmit="return validateForm()">
            <div class="form-container">
                <table>
                    <tr>
                        <td>Score ID</td>
                        <td><input type="text" name="id" disabled="disabled" value="<%=score.getId()%>" /></td>
                    </tr>
                    <tr>
                        <td>Game ID</td>
                        <td><input type="text" name="game_id" value="<%=score.getGame_id()%>" placeholder="e.g., GM123" /></td>
                    </tr>
                    <tr>
                        <td>User ID</td>
                        <td><input type="text" name="user_id" value="<%=score.getUser_id()%>" placeholder="e.g., USR456" /></td>
                    </tr>
                    <tr>
                        <td>Score</td>
                        <td><input type="text" name="score" value="<%=score.getScore()%>" placeholder="e.g., 1000" /></td>
                    </tr>
                    <tr>
                        <td>Date</td>
                        <td><input type="text" name="date" value="<%=score.getDate()%>" placeholder="YYYY-MM-DD" /></td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="hidden" name="id" value="<%=score.getId()%>" />
                            <input type="submit" value="Update Score" class="update-button" />
                        </td>
                    </tr>
                </table>
            </div>
        </form>
        
        <div class="form-container">
            <table>
                <tr>
                    <td colspan="2">
                        <form method="POST" action="DeleteScoreServlet">
                            <input type="hidden" name="id" value="<%=score.getId()%>" />
                            <input type="submit" value="Delete Score" class="delete-button" />
                        </form>
                    </td>
                </tr>
            </table>
        </div>
    </div>
    
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Ahsan R M, Group 7.1, SLIIT</p>
    </footer>
</body>
</html>