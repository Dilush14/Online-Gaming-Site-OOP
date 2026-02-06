package com.oop.model;

public class Player {
	private String id;
	private String name;
	private String gender;
	private String email;
	private String phoneNumber;
	
	public Player()
	{
		
	}

	public Player(String id, String name, String gender, String email, String phoneNumber) {
		
		this.id = id;
		this.name = name;
		this.gender = gender;
		this.email = email;
		this.phoneNumber = phoneNumber;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}
	
	@Override
	public String toString() {
		// TODO Auto-generated method stub
		return "Game ID : " + this.id + "\nGame Name : " + this.name + "\nGender : " + this.gender +
				   "\nEmail : " + this.email + "\nPhone Number : " + this.phoneNumber + "\n";
	}
}
