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

public class GetReportServlet extends HttpServlet{
	
private static final long serialVersionUID = 1L;
	
	public GetReportServlet() {
		super();
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

 		String reportID = request.getParameter("id");			
 		ReportService reportService = new ReportServiceImpl();
 		Report report = reportService.getReportByID(reportID);

		request.setAttribute("report", report);
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/getReport.jsp");
		dispatcher.forward(request, response);
	}
}
