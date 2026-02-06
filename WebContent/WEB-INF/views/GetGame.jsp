<%@page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Game"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/GameGet.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let title = document.forms["updateForm"]["title"].value.trim();
    let description = document.forms["updateForm"]["description"].value.trim();
    let type = document.forms["updateForm"]["type"].value;
    let year = document.forms["updateForm"]["year"].value.trim();
    let price = document.forms["updateForm"]["price"].value.trim();
    
    let error = "";
    if (title === "") error += "Title is required.\n";
    if (description === "") error += "Description is required.\n";
    if (type === "") error += "Game type is required.\n";
    if (year === "") {
        error += "Year is required.\n";
    } else if (isNaN(year) || year < 1900 || year > 2025) {
        error += "Year must be a number between 1900 and 2025.\n";
    }
    if (price === "") {
        error += "Price is required.\n";
    } else if (isNaN(price) || price < 0) {
        error += "Price must be a non-negative number.\n";
    }
    
    if (error !== "") {
        alert(error);
        return false;
    }
    return true;
}

// Display alerts on page load
window.onload = function() {
    <% if (request.getAttribute("success") != null) { %>
        alert("<%= request.getAttribute("success") %>");
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
        alert("<%= request.getAttribute("error").toString().replace("\n", "\\n") %>");
    <% } %>
};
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
    <h2 class="h2">Get Game Page</h2>
    <br><br>
    <% Game game = (Game) request.getAttribute("game"); %>
    <% if (request.getAttribute("error") != null) { %>
        <div style="color: red;"><%= request.getAttribute("error") %></div>
    <% } %>
    <form name="updateForm" method="post" action="UpdateGameServlet" onsubmit="return validateForm()">
        <table>
            <tr>
                <td>Game ID</td>
                <td><input type="text" name="id" disabled="disabled" value="<%=game.getId()%>" /></td>
            </tr>
            <tr>
                <td>Game Title</td>
                <td><input type="text" name="title" value="<%=game.getTitle()%>" required /></td>
            </tr>
            <tr>
                <td>Description</td>
                <td><input type="text" name="description" value="<%=game.getDescription()%>" required /></td>
            </tr>
            <tr>
                <td>Type of the game</td>
                <td>
                    <select name="type" required>
                        <option value="">Select Type</option>
                        <option value="Action" <%= game.getType().equals("Action") ? "selected" : "" %>>Action</option>
                        <option value="Adventure" <%= game.getType().equals("Adventure") ? "selected" : "" %>>Adventure</option>
                        <option value="RPG" <%= game.getType().equals("RPG") ? "selected" : "" %>>RPG</option>
                        <option value="Strategy" <%= game.getType().equals("Strategy") ? "selected" : "" %>>Strategy</option>
                        <option value="Sports" <%= game.getType().equals("Sports") ? "selected" : "" %>>Sports</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Released Year</td>
                <td><input type="number" name="year" value="<%=game.getYear()%>" min="1900" max="2025" required /></td>
            </tr>
            <tr>
                <td>Price of the game</td>
                <td><input type="number" name="price" value="<%=String.format("%.2f", game.getPrice())%>" step="0.01" min="0" required /></td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="hidden" name="id" value="<%=game.getId()%>" />
                    <input type="submit" value="Update Game" class="update-button"/>
                </td>
            </tr>
        </table>
    </form>
    <div class="delete-button-container">
        <form method="POST" action="DeleteGameServlet">
            <input type="hidden" name="id" value="<%=game.getId()%>" />
            <input type="submit" value="Delete Game" class="delete-button" />
        </form>
    </div>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Dilushgaran S, Group 8.2, SLIIT</p>
    </footer>
</body>
</html>