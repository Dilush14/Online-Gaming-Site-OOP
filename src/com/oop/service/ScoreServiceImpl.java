package com.oop.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.oop.model.Score;
import com.oop.util.DBConnection;

public class ScoreServiceImpl implements ScoreService {

	private static Connection con;

	private PreparedStatement statement;
	
	public void addScore(Score score) {
		
		try {
			con = DBConnection.getDBConnection();
			
			statement = con.prepareStatement("insert into scores (id, game_id, user_id, score, date) values (?, ?, ?, ?, ?)");
			
			con.setAutoCommit(false);
			
			statement.setString(1, score.getId());
			statement.setString(2, score.getGame_id());
			statement.setString(3, score.getUser_id());
			statement.setString(4, score.getScore());
			statement.setString(5, score.getDate());
			
			// Add score
			statement.execute();
			con.commit();

		}
		
		catch (SQLException e) {
			System.out.println(e.getMessage());
		}
	}

	public Score getScoreByID(String scoreID) {
		return actionOnScore(scoreID).get(0);
	}
	
	public ArrayList<Score> getScore() {
		return actionOnScore(null);
	}

	public void removeScore(String scoreID) {
		if (scoreID != null && !scoreID.isEmpty()) {
			
			try {
				con = DBConnection.getDBConnection();
				statement = con.prepareStatement("delete from scores where scores.id = ?");
				statement.setString(1, scoreID);
				statement.executeUpdate();
			}
			
			catch (SQLException e) {
				System.out.println(e.getMessage());;
			}
		}
	}

	private ArrayList<Score> actionOnScore(String scoreID) {
		ArrayList<Score> scoreList = new ArrayList<Score>();
		
		try {
			con = DBConnection.getDBConnection();
			
			if (scoreID != null && !scoreID.isEmpty()) {
				
				statement = con.prepareStatement("select * from scores where scores.id = ?");
				
				statement.setString(1, scoreID);
			}
			
			else {
				statement = con.prepareStatement("select * from scores");
			}
			
			ResultSet resultSet = statement.executeQuery();

			while (resultSet.next()) {
				Score score = new Score();
				score.setId(resultSet.getString(1));
				score.setGame_id(resultSet.getString(2));
				score.setUser_id(resultSet.getString(3));
				score.setScore(resultSet.getString(4));
				score.setDate(resultSet.getString(5));
				scoreList.add(score);
			}

		}
		
		catch (SQLException e) {
			System.out.println(e.getMessage());;
		}
		
		return scoreList;
	}

	public void updateScore(Score score) {
//		if (scoreID != null && !scoreID.isEmpty()) {
			try {
				con = DBConnection.getDBConnection();
				
				statement = con.prepareStatement("update scores set game_id = ?, user_id = ?, score = ?, date = ? where id = ?");
				
				statement.setString(1, score.getGame_id());
				statement.setString(2, score.getUser_id());
				statement.setString(3, score.getScore());
				statement.setString(4, score.getDate());
				statement.setString(5, score.getId());
				
				statement.executeUpdate();

			}
			
			catch (SQLException e) {
				System.out.println(e.getMessage());;
			}
		}
		
//		return getScoreByID(scoreID);
//	}
}