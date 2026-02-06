package com.oop.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.oop.model.Report;
import com.oop.util.DBConnection;

public class ReportServiceImpl implements ReportService {

	private static Connection conn;

	private PreparedStatement statement;

	public void addReport(Report report) {
		
		try {
			conn = DBConnection.getDBConnection();
			
			statement = conn.prepareStatement("insert into report (id, title, type, month, status)values (?, ?, ?, ?, ?)");
			conn.setAutoCommit(false);
			
			statement.setString(1, report.getId());
			statement.setString(2, report.getTitle());
			statement.setString(3, report.getType());
			statement.setInt(4, report.getMonth());
			statement.setString(5, report.getStatus());
			
			
			statement.execute();
			conn.commit();

		} catch (SQLException e) {
			System.out.println(e.getMessage());
		} 
	}


	public Report getReportByID(String reportID) {

		return actionOnReport(reportID).get(0);
	}

	public ArrayList<Report> getReport() {
		
		return actionOnReport(null);
	}

	public void removeReport(String reportID) {

		
		if (reportID != null && !reportID.isEmpty()) {
			
			try {
				conn = DBConnection.getDBConnection();
				statement = conn.prepareStatement("delete from report where report.id = ?");
				statement.setString(1, reportID);
				statement.executeUpdate();
			} catch (SQLException e) {
				System.out.println(e.getMessage());
			} 
		}
	}


	private ArrayList<Report> actionOnReport(String reportID) {

		ArrayList<Report> reportList = new ArrayList<Report>();
		try {
			conn = DBConnection.getDBConnection();
		
			if (reportID != null && !reportID.isEmpty()) {
		
				statement = conn.prepareStatement(" select * from report where report.id = ?");
				statement.setString(1, reportID);
			}
	
			else {
				statement = conn.prepareStatement("select * from report");
			}
			ResultSet resultSet = statement.executeQuery();

			while (resultSet.next()) {
				Report report = new Report();
				report.setId(resultSet.getString(1));
				report.setTitle(resultSet.getString(2));
				report.setType(resultSet.getString(3));
				report.setMonth(resultSet.getInt(4));
				report.setStatus(resultSet.getString(5));
				reportList.add(report);
			}

		} catch (SQLException e) {
			System.out.println(e.getMessage());
		} 
		return reportList;
	}

	public void updateReport(Report report) {

//		if (reportID != null && !reportID.isEmpty()) {

			try {
				conn = DBConnection.getDBConnection();
				statement = conn.prepareStatement("update report set title = ?, type = ?, month = ?, status = ? where id = ?");
				
				statement.setString(1, report.getTitle());
				statement.setString(2, report.getType());
				statement.setInt(3, report.getMonth());
				statement.setString(4, report.getStatus());
				statement.setString(5, report.getId());
				statement.executeUpdate();

			} catch (SQLException e) {
				System.out.println(e.getMessage());
			} 
		}
//		return getReportByID(reportID);
//	}
}