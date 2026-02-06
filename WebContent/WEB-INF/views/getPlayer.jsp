<%@page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Player"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/playerGet.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let isValid = true;
    const name = document.forms["updatePlayerForm"]["name"].value.trim();
    const gender = document.querySelector('input[name="gender"]:checked');
    const email = document.forms["updatePlayerForm"]["email"].value.trim();
    const phoneNumber = document.forms["updatePlayerForm"]["phoneNumber"].value.trim();

    // Reset error messages
    document.querySelectorAll('.error-message').forEach(e => e.textContent = '');

    // Validate Player Name
    if (!name) {
        document.getElementById('nameError').textContent = 'Player Name is required';
        isValid = false;
    } else if (!/^[a-zA-Z\s]{1,50}$/.test(name)) {
        document.getElementById('nameError').textContent = 'Player Name must contain only letters and spaces, up to 50 characters';
        isValid = false;
    }

    // Validate Gender
    if (!gender) {
        document.getElementById('genderError').textContent = 'Please select a gender';
        isValid = false;
    }

    // Validate Email
    if (!email) {
        document.getElementById('emailError').textContent = 'Email is required';
        isValid = false;
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        document.getElementById('emailError').textContent = 'Please enter a valid email address';
        isValid = false;
    }

    // Validate Phone Number
    if (!phoneNumber) {
        document.getElementById('phoneError').textContent = 'Phone Number is required';
        isValid = false;
    } else if (!/^\+?\d{10,12}$/.test(phoneNumber.replace(/\D/g, ''))) {
        document.getElementById('phoneError').textContent = 'Phone Number must be 10-12 digits (e.g., +94712345678 or 0712345678)';
        isValid = false;
    }

    if (!isValid) {
        alert('Please correct the errors in the form');
    }
    return isValid;
}
</script>
</head>
<body>
    <header>
        <div class="header-content">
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

    <h2 class="h2">Get Player Page</h2>
    <br><br>

    <%
        Player player = (Player) request.getAttribute("player");
    %>

    <form name="updatePlayerForm" method="post" action="UpdatePlayerServlet" onsubmit="return validateForm()">
        <div class="form-container">
            <table>
                <tr>
                    <td>Player ID</td>
                    <td>
                        <input type="text" name="id" disabled="disabled" value="<%=player.getId()%>" />
                    </td>
                </tr>
                <tr>
                    <td>Player Name</td>
                    <td>
                        <input type="text" name="name" value="<%=player.getName()%>" />
                        <div class="error-message" id="nameError"></div>
                    </td>
                </tr>
                <tr>
                    <td>Player Gender</td>
                    <td>
                        <label class="radio-label">
                            <input type="radio" name="gender" value="Male" <%= "Male".equals(player.getGender()) ? "checked" : "" %> /> Male
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="gender" value="Female" <%= "Female".equals(player.getGender()) ? "checked" : "" %> /> Female
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="gender" value="Other" <%= "Other".equals(player.getGender()) ? "checked" : "" %> /> Other
                        </label>
                        <div class="error-message" id="genderError"></div>
                    </td>
                </tr>
                <tr>
                    <td>Player Email</td>
                    <td>
                        <input type="text" name="email" value="<%=player.getEmail()%>" />
                        <div class="error-message" id="emailError"></div>
                    </td>
                </tr>
                <tr>
                    <td>Player Phone Number</td>
                    <td>
                        <input type="text" name="phoneNumber" value="<%=player.getPhoneNumber()%>" />
                        <div class="error-message" id="phoneError"></div>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="hidden" name="id" value="<%=player.getId()%>" />
                        <input type="submit" value="Update Player" class="update-button" />
                    </td>
                </tr>
            </table>
        </div>
    </form>

    <div class="form-container">
        <table>
            <tr>
                <td colspan="2">
                    <form method="POST" action="DeletePlayerServlet">
                        <input type="hidden" name="id" value="<%=player.getId()%>" />
                        <input type="submit" value="Delete Player" class="delete-button" />
                    </form>
                </td>
            </tr>
        </table>
    </div>

    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Ali Afrash M I, Group 7.1, SLIIT</p>
    </footer>
</body>
</html>