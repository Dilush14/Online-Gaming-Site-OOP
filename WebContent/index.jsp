<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Home.css" />
<title>Online Gaming Site</title>
</head>
<body>
    <header>
        <div class="header-content">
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
    
    <main>
        <section class="hero">
            <div class="hero-overlay">
                <h2>Welcome to the Ultimate Gaming Hub</h2>
                <p>Discover, track, and manage your gaming world in one place.</p>
            </div>
        </section>

        <section id="features" class="features">
            <h2>Explore Our Features</h2>
            <div class="feature-cards">
                <div class="card">
                    <h3>Games</h3>
                    <p>Add, update, and manage your favorite games with ease.</p>
                    <a href="homeView_Game.jsp" class="card-link">Go to Games</a>
                </div>
                <div class="card">
                    <h3>Scores</h3>
                    <p>Track and analyze game scores to improve your performance.</p>
                    <a href="homeView_Score.jsp" class="card-link">Go to Scores</a>
                </div>
                <div class="card">
                    <h3>Players</h3>
                    <p>Manage player profiles and their gaming stats.</p>
                    <a href="homeView_Player.jsp" class="card-link">Go to Players</a>
                </div>
                <div class="card">
                    <h3>Reports</h3>
                    <p>Generate and review detailed reports on gaming activities.</p>
                    <a href="homeView_Report.jsp" class="card-link">Go to Reports</a>
                </div>
            </div>
        </section>
    </main>
    
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Dilushgaran S, Group 8.2, SLIIT</p>
    </footer>
</body>
</html>