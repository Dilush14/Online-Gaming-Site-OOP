<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import="com.oop.model.Report"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.oop.service.ReportService"%>
<%@page import="com.oop.service.ReportServiceImpl"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/ReportList.css" />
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
    <div align="left">
        <table border="1" cellpadding="12">
        <h6></h6><br><h6></h6>
            <caption><h2>List Of Reports</h2></caption>
            <tr>
                <th>Report ID</th>
                <th>Report Title</th>
                <th>Report Type</th>
                <th>Month</th>
                <th>Status</th>
                <th>Select</th>
            </tr>
            <%
                ReportService reportService = new ReportServiceImpl();
                ArrayList<Report> arrayList = reportService.getReport();
                for (Report report : arrayList) {
            %>
            <tr>
                <td><%=report.getId()%></td>
                <td><%=report.getTitle()%></td>
                <td><%=report.getType()%></td>
                <td><%=report.getMonth()%></td>
                <td><%=report.getStatus()%></td>
                <td>
                    <form method="POST" action="GetReportServlet">
                        <input type="hidden" name="id" value="<%=report.getId()%>"/>
                        <input type="submit" value="Select Report" class="select-button" />
                    </form>
                </td>
            </tr>
            <%
                }
            %>
        </table>
    </div>
        <br><br>
            <center><a href="homeView_Report.jsp">Add a Report</a></center>
        <br><br>
    <footer>
        <p>© 2025 Online Gaming Site. All rights reserved.</p>
        <p>Developed by Silomy A C S, Group 6.1, SLIIT</p>
    </footer>
</body>
</html>