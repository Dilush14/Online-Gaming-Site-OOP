package com.oop.model;

public class Report {
	private String id;
	private String title;
	private String type;
	private int month;
	private String status;
	
	public Report() {}

	public Report(String id, String title, String type, int month, String status) {
		this.id = id;
		this.title = title;
		this.type = type;
		this.month = month;
		this.status = status;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public int getMonth() {
		return month;
	}

	public void setMonth(int month) {
		this.month = month;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
	
	
	@Override
	public String toString() {
		return "Report ID : " + this.id + "\nReport Title : " + this.title + "\nType : " + this.type +
				   "\nMonth : " + this.month + "\nStatus : " + this.status + "\n";
	}
}
