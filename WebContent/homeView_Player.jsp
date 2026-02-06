<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/player.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let isValid = true;
    const id = document.forms["addPlayerForm"]["id"].value.trim();
    const name = document.forms["addPlayerForm"]["name"].value.trim();
    const gender = document.querySelector('input[name="gender"]:checked');
    const email = document.forms["addPlayerForm"]["email"].value.trim();
    const phoneNumber = document.forms["addPlayerForm"]["phoneNumber"].value.trim();

    // Reset error messages
    document.querySelectorAll('.error-message').forEach(e => e.textContent = '');

    // Validate Player ID
    if (!id) {
        document.getElementById('idError').textContent = 'Player ID is required';
        isValid = false;
    } else if (!/^[a-zA-Z0-9]{1,10}$/.test(id)) {
        document.getElementById('idError').textContent = 'Player ID must be alphanumeric, up to 10 characters';
        isValid = false;
    }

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
<body class="body">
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

    <div class="main-content">
        <h2 class="h2">Add Player Page</h2>
        <br><br>
        <form name="addPlayerForm" method="POST" action="AddPlayerServlet" onsubmit="return validateForm()">
            <div class="form-container">
                <table>
                    <tr>
                        <td>Player ID</td>
                        <td>
                            <input type="text" name="id" />
                            <div class="error-message" id="idError"></div>
                        </td>
                    </tr>
                    <tr>
                        <td>Player Name</td>
                        <td>
                            <input type="text" name="name" />
                            <div class="error-message" id="nameError"></div>
                        </td>
                    </tr>
                    <tr>
                        <td>Player Gender</td>
                        <td>
                            <label class="radio-label">
                                <input type="radio" name="gender" value="Male" /> Male
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="gender" value="Female" /> Female
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="gender" value="Other" /> Other
                            </label>
                            <div class="error-message" id="genderError"></div>
                        </td>
                    </tr>
                    <tr>
                        <td>Player Email</td>
                        <td>
                            <input type="text" name="email" />
                            <div class="error-message" id="emailError"></div>
                        </td>
                    </tr>
                    <tr>
                        <td>Player PhoneNumber</td>
                        <td>
                            <input type="text" name="phoneNumber" />
                            <div class="error-message" id="phoneError"></div>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2"><input type="submit" value="Add Player" class="add-button" /></td>
                    </tr>
                    <tr>
                        <td colspan="2"><input type="reset" value="Reset" class="reset-button" /></td>
                    </tr>
                </table>
            </div>
        </form>
        <form method="POST" action="ListPlayerServlet">
            <div class="form-container">
                <table>
                    <tr>
                        <td colspan="2"><input type="submit" value="List All Players" class="list-button" /></td>
                    </tr>
                </table>
            </div>
        </form>
    </div>

    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Ali Afrash M I, Group 7.1, SLIIT</p>
    </footer>
</body>
</html>