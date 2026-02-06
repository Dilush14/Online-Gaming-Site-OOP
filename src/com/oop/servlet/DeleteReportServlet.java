package com.oop.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oop.service.ReportService;
import com.oop.service.ReportServiceImpl;

public class DeleteReportServlet extends HttpServlet{
	
private static final long serialVersionUID = 1871871796669342804L;
	
	public DeleteReportServlet() {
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
		reportService.removeReport(reportID);

		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/WEB-INF/views/listReport.jsp");
		dispatcher.forward(request, response);
	}
}
