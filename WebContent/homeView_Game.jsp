<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Game.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let id = document.forms["gameForm"]["id"].value.trim();
    let title = document.forms["gameForm"]["title"].value.trim();
    let description = document.forms["gameForm"]["description"].value.trim();
    let type = document.forms["gameForm"]["type"].value;
    let year = document.forms["gameForm"]["year"].value.trim();
    let price = document.forms["gameForm"]["price"].value.trim();
    
    let error = "";
    if (id === "") error += "Game ID is required.\n";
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
<body class="body">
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
    <h2 class="h2">Add Game Page</h2>
    Online Gaming Site
    <br><br>
    <% if (request.getAttribute("error") != null) { %>
        <div style="color: red;"><%= request.getAttribute("error") %></div>
    <% } %>
    <form name="gameForm" method="POST" action="AddGameServlet" onsubmit="return validateForm()">
        <table>
            <tr>
                <td>Game ID</td>
                <td><input type="text" name="id" required /></td>
            </tr>
            <tr>
                <td>Title</td>
                <td><input type="text" name="title" required /></td>
            </tr>
            <tr>
                <td>Description</td>
                <td><input type="text" name="description" required /></td>
            </tr>
            <tr>
                <td>Type</td>
                <td>
                    <select name="type" required>
                        <option value="">Select Type</option>
                        <option value="Action">Action</option>
                        <option value="Adventure">Adventure</option>
                        <option value="RPG">RPG</option>
                        <option value="Strategy">Strategy</option>
                        <option value="Sports">Sports</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Released Year</td>
                <td><input type="number" name="year" min="1900" max="2025" required /></td>
            </tr>
            <tr>
                <td>Price</td>
                <td><input type="number" name="price" step="0.01" min="0" required /></td>
            </tr>
            <tr>
                <td colspan="2"><input type="submit" value="Add Game" class="add-button" /></td>
            </tr>
            <tr>
                <td colspan="2"><input type="reset" value="Reset" class="reset-button" /></td>
            </tr>
        </table>
    </form>
    <form method="POST" action="ListGameServlet">
        <table>
            <tr>
                <td colspan="2"><input type="submit" value="List All Games" class="list-button" /></td>
            </tr>
        </table>
    </form>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Dilushgaran S, Group 8.2, SLIIT</p>
    </footer>
</body>
</html>