package com.oop.model;

public class Score {
	private String id;
	private String game_id;
	private String user_id;
	private String score;
	private String date;
	
	public Score() {}
	
	public Score(String id, String game_id, String user_id, String score, String date) {
		this.id = id;
		this.game_id = game_id;
		this.user_id = user_id;
		this.score = score;
		this.date = date;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getGame_id() {
		return game_id;
	}

	public void setGame_id(String game_id) {
		this.game_id = game_id;
	}

	public String getUser_id() {
		return user_id;
	}

	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}

	public String getScore() {
		return score;
	}

	public void setScore(String score) {
		this.score = score;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}
	
	@Override
	public String toString() {
		return "Score ID : " + this.id + "\nGame ID : " + this.game_id + "\nPlayer ID : " + this.user_id +
				   "\nScore : " + this.score + "\nDate : " + this.date + "\n";
	}
}