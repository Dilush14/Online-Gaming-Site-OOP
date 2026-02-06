package com.oop.model;

public class Game {

	private String id;
	private String title;
	private String description;
	private String type;
	private int year;
	private double price;
	
	public Game() {}
	
	public Game(String id, String title, String description, String type, int year, double price) {
		this.id = id;
		this.title = title;
		this.description = description;
		this.type = type;
		this.year = year;
		this.price = price;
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

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public int getYear() {
		return year;
	}

	public void setYear(int year) {
		this.year = year;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	@Override
	public String toString() {
		return "Game ID : " + this.id + "\nGame Title : " + this.title + "\nDescription : " + this.description +
			   "\nGame Type : " + this.type + "\nReleased Year : " + this.year + "\nCost : " + this.price + "\n";
	}
}