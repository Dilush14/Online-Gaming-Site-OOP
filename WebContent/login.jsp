<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Login.css" />
<title>Online Gaming Site - Login</title>
<script>
window.onload = function() {
    // Check for error attribute and display alert if present
    <% if (request.getAttribute("error") != null) { %>
        alert("<%= request.getAttribute("error").toString().replace("\"", "\\\"").replace("\n", "\\n") %>");
    <% } %>
};
</script>
</head>
<body>
	<header>
        <div class="header-content">
            <h1>Online Gaming Site</h1>
            <div class="header-date">
                <%= new java.text.SimpleDateFormat("EEEE, MMMM d, yyyy").format(new java.util.Date()) %>
            </div>
        </div>
    </header>
    <div class="login-container">
        <h2>Login</h2>
        <form method="POST" action="LoginServlet">
            <div class="form-group">
                <label for="username">Username:</label>
                <input type="text" id="username" name="username" required />
            </div>
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required />
            </div>
            <div class="form-group">
                <input type="submit" value="Login" class="login-button" />
            </div>
        </form>
    </div>
</body>
<footer>
    <p>© 2025 Online Gaming Site. All rights reserved.</p>
    <p>Developed by Dilushgaran S, Group 8.2, SLIIT</p>
</footer>
</html>