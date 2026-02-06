package com.oop.servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.oop.model.Report;
import com.oop.service.ReportService;
import com.oop.service.ReportServiceImpl;

public class UpdateReportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UpdateReportServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Optionally redirect to GetReportServlet if needed
        response.sendRedirect("GetReportServlet");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String type = request.getParameter("type");
        String monthStr = request.getParameter("month");
        String status = request.getParameter("status");

        // Server-side validation
        StringBuilder error = new StringBuilder();
        if (id == null || id.trim().isEmpty()) error.append("Report ID is required.<br>");
        else if (id.trim().length() > 10) error.append("Report ID must not exceed 10 characters.<br>");
        if (title == null || title.trim().isEmpty()) error.append("Title is required.<br>");
        if (type == null || type.trim().isEmpty()) error.append("Report type is required.<br>");
        if (monthStr == null || monthStr.trim().isEmpty()) error.append("Month is required.<br>");
        else {
            try {
                int month = Integer.parseInt(monthStr);
                if (month < 1 || month > 12) {
                    error.append("Month must be between 1 and 12.<br>");
                }
            } catch (NumberFormatException e) {
                error.append("Month must be a valid number.<br>");
            }
        }
        if (status == null || status.trim().isEmpty()) error.append("Status is required.<br>");

        if (error.length() > 0) {
            request.setAttribute("error", error.toString());
            // Pass the form data back to the JSP without creating a Report object
            request.setAttribute("id", id);
            request.setAttribute("title", title);
            request.setAttribute("type", type);
            request.setAttribute("month", monthStr);
            request.setAttribute("status", status);
            RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/getReport.jsp");
            dispatcher.forward(request, response);
            return;
        }

        // Create Report object only after validation passes
        Report report = new Report();
        report.setId(id);
        report.setTitle(title);
        report.setType(type);
        report.setMonth(Integer.parseInt(monthStr));
        report.setStatus(status);

        ReportService reportService = new ReportServiceImpl();
        reportService.updateReport(report);

        RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listReport.jsp");
        dispatcher.forward(request, response);
    }
}