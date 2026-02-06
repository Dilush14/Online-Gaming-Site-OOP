package com.oop.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.oop.model.Game;
import com.oop.util.DBConnection;

public class GameServiceImpl implements GameService{

	/** Initialize logger */
	public static final Logger log = Logger.getLogger(GameService.class.getName());

	private static Connection con;

	private PreparedStatement statement;

	public void addGame(Game game) {
		try {
			con = DBConnection.getDBConnection();
			
			statement = con.prepareStatement("insert into game (id, title, description, type, year, price) values (?, ?, ?, ?, ?, ?)");
			
			con.setAutoCommit(false);
			
			statement.setString(1, game.getId());
			statement.setString(2, game.getTitle());
			statement.setString(3, game.getDescription());
			statement.setString(4, game.getType());
			statement.setInt(5, game.getYear());
			statement.setDouble(6, game.getPrice());
			
			statement.execute();
			con.commit();

		}
		
		catch (SQLException e) {
			log.log(Level.SEVERE, e.getMessage());
		}
		
		finally {
			try {
				if (statement != null) {
					statement.close();
				}
				
				if (con != null) {
					con.close();
				}
			}
			
			catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
		}
	}

	public Game getGameByID(String gameID) {
		return actionOnGame(gameID).get(0);
	}
	
	public ArrayList<Game> getGame() {
		return actionOnGame(null);
	}

	public void removeGame(String gameID) {
		if (gameID != null && !gameID.isEmpty()) {
			try {
				con = DBConnection.getDBConnection();
				
				statement = con.prepareStatement("delete from game where game.id = ?");
				
				statement.setString(1, gameID);
				statement.executeUpdate();
			}
			
			catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
			
			finally {
				try {
					if (statement != null) {
						statement.close();
					}
					
					if (con != null) {
						con.close();
					}
					
				}
				
				catch (SQLException e) {
					log.log(Level.SEVERE, e.getMessage());
				}
			}
		}
	}

	private ArrayList<Game> actionOnGame(String gameID) {
		ArrayList<Game> gameList = new ArrayList<Game>();
		try {
			con = DBConnection.getDBConnection();
			if (gameID != null && !gameID.isEmpty()) {
				statement = con.prepareStatement("select * from game where game.id = ?");
				
				statement.setString(1, gameID);
			}
			
			else {
				statement = con.prepareStatement("select * from game");
			}
			
			ResultSet resultSet = statement.executeQuery();

			while (resultSet.next()) {
				Game game = new Game();
				game.setId(resultSet.getString(1));
				game.setTitle(resultSet.getString(2));
				game.setDescription(resultSet.getString(3));
				game.setType(resultSet.getString(4));
				game.setYear(resultSet.getInt(5));
				game.setPrice(resultSet.getDouble(6));
				gameList.add(game);
			}

		}
		
		catch (SQLException e) {
			log.log(Level.SEVERE, e.getMessage());
		}
		
		finally {
			try {
				if (statement != null) {
					statement.close();
				}
				
				if (con != null) {
					con.close();
				}
			}
			
			catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
		}
		
		return gameList;
	}

	public void updateGame(Game game) {
//		if (gameID != null && !gameID.isEmpty()) {
			try {
				con = DBConnection.getDBConnection();
				
				statement = con.prepareStatement("update game set title = ?, description = ?, type = ?, year = ?, price = ? where id = ?");
				
				statement.setString(1, game.getTitle());
				statement.setString(2, game.getDescription());
				statement.setString(3, game.getType());
				statement.setInt(4, game.getYear());
				statement.setDouble(5, game.getPrice());
				statement.setString(6, game.getId());
				
				statement.executeUpdate();

			}
			
			catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
			
			finally {
				try {
					if (statement != null) {
						statement.close();
					}
					
					if (con != null) {
						con.close();
					}
					
				} 
				
				catch (SQLException e) {
					log.log(Level.SEVERE, e.getMessage());
				}
			}
//		}
		
//		return getGameByID(gameID);
	}
}