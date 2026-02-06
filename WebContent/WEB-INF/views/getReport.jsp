<%@page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Report"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/ReportGet.css" />
<title>Online Gaming Site</title>
<script>
function validateForm() {
    let title = document.forms["updateForm"]["title"].value.trim();
    let type = document.forms["updateForm"]["type"].value;
    let month = document.forms["updateForm"]["month"].value.trim();
    let status = document.forms["updateForm"]["status"].value;
    
    let error = "";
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
    <div class="main-content">
        <h2 class="h2">Get Report Page</h2>
        <div class="form-container">
            <% 
                // Check if a Report object is present (from GetReportServlet)
                Report report = (Report) request.getAttribute("report");
                // Check if individual attributes are present (from UpdateReportServlet on validation failure)
                String id = request.getAttribute("id") != null ? (String) request.getAttribute("id") : (report != null ? report.getId() : "");
                String title = request.getAttribute("title") != null ? (String) request.getAttribute("title") : (report != null ? report.getTitle() : "");
                String type = request.getAttribute("type") != null ? (String) request.getAttribute("type") : (report != null ? report.getType() : "");
                String month = request.getAttribute("month") != null ? (String) request.getAttribute("month") : (report != null ? String.valueOf(report.getMonth()) : "");
                String status = request.getAttribute("status") != null ? (String) request.getAttribute("status") : (report != null ? report.getStatus() : "");
            %>
            <% if (request.getAttribute("error") != null) { %>
                <div style="color: red;"><%= request.getAttribute("error") %></div>
            <% } %>
            <form name="updateForm" method="post" action="UpdateReportServlet" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td>Report ID</td>
                        <td><input type="text" name="id" disabled="disabled" value="<%= id %>" /></td>
                    </tr>
                    <tr>
                        <td>Report Title</td>
                        <td><input type="text" name="title" value="<%= title %>" required /></td>
                    </tr>
                    <tr>
                        <td>Type of the report</td>
                        <td>
                            <select name="type" required>
                                <option value="">Select Type</option>
                                <option value="Sales" <%= "Sales".equals(type) ? "selected" : "" %>>Sales</option>
                                <option value="User" <%= "User".equals(type) ? "selected" : "" %>>User</option>
                                <option value="Performance" <%= "Performance".equals(type) ? "selected" : "" %>>Performance</option>
                                <option value="Bug" <%= "Bug".equals(type) ? "selected" : "" %>>Bug</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Month</td>
                        <td><input type="number" name="month" value="<%= month %>" required step="1" min="1" max="12" /></td>
                    </tr>
                    <tr>
                        <td>Status</td>
                        <td>
                            <select name="status" required>
                                <option value="">Select Status</option>
                                <option value="Pending" <%= "Pending".equals(status) ? "selected" : "" %>>Pending</option>
                                <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : "" %>>In Progress</option>
                                <option value="Completed" <%= "Completed".equals(status) ? "selected" : "" %>>Completed</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="hidden" name="id" value="<%= id %>" />
                            <div style="text-align: center;"><input type="submit" value="Update Report" class="update-button"/></div>
                        </td>
                    </tr>
                </table>
            </form>
            <table>
                <tr>
                    <td colspan="2">
                        <form method="POST" action="DeleteReportServlet">
                            <input type="hidden" name="id" value="<%= id %>" />
                            <div style="text-align: center;"><input type="submit" value="Delete Report" class="delete-button"/></div>
                        </form>
                    </td>
                </tr>
            </table>
        </div>
    </div>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Silomy A C S, Group 6.1, SLIIT</p>
    </footer>
</body>
</html>