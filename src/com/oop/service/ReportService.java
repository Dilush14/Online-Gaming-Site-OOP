package com.oop.service;

import java.util.ArrayList;

import com.oop.model.Report;

public interface ReportService {

	public void addReport(Report report);

	public Report getReportByID(String reportID);

	public ArrayList<Report> getReport();

	public void removeReport(String reportID);

	public void updateReport(Report report);
}