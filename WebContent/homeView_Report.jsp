<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/Report.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let id = document.forms["reportForm"]["id"].value.trim();
    let title = document.forms["reportForm"]["title"].value.trim();
    let type = document.forms["reportForm"]["type"].value;
    let month = document.forms["reportForm"]["month"].value.trim();
    let status = document.forms["reportForm"]["status"].value;
    
    let error = "";
    if (id === "") error += "Report ID is required.\n";
    else if (id.length > 10) error += "Report ID must not exceed 10 characters.\n";
    if (title === "") error += "Title is required.\n";
    if (type === "") error += "Report type is required.\n";
    if (month === "") error += "Month is required.\n";
    else {
        let monthNum = parseInt(month);
        if (isNaN(monthNum) || monthNum < 1 || monthNum > 12) {
            error += "Month must be a number between 1 and 12.\n";
        }
    }
    if (status === "") error += "Status is required.\n";
    
    if (error !== "") {
        alert(error);
        return false;
    }
    return true;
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
        <h2 class="h2">Add Report Page</h2>
        <div class="form-container">
            <% if (request.getAttribute("error") != null) { %>
                <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>
            <form name="reportForm" method="POST" action="AddReportServlet" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td>Report ID</td>
                        <td><input type="text" name="id" placeholder="Enter Report ID" required /></td>
                    </tr>
                    <tr>
                        <td>Report Title</td>
                        <td><input type="text" name="title" placeholder="Enter Report Title" required /></td>
                    </tr>
                    <tr>
                        <td>Report Type</td>
                        <td>
                            <select name="type" required>
                                <option value="">Select Type</option>
                                <option value="Sales">Sales</option>
                                <option value="User">User</option>
                                <option value="Performance">Performance</option>
                                <option value="Bug">Bug</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Month</td>
                        <td><input type="number" name="month" placeholder="Enter the Month" required /></td>
                    </tr>
                    <tr>
                        <td>Status</td>
                        <td>
                            <select name="status" required>
                                <option value="">Select Status</option>
                                <option value="Pending">Pending</option>
                                <option value="In Progress">In Progress</option>
                                <option value="Completed">Completed</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2"><input type="submit" value="Add Report" class="add-button" /></td>
                    </tr>
                    <tr>
                        <td colspan="2"><input type="reset" value="Reset" class="reset-button" /></td>
                    </tr>
                </table>
            </form>
            <form method="POST" action="ListReportServlet">
                <table>
                    <tr>
                        <td colspan="2"><input type="submit" value="List All Reports" class="list-button" /></td>
                    </tr>
                </table>
            </form>
        </div>
    </div>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Silomy A C S, Group 6.1, SLIIT</p>
    </footer>
</body>
</html>