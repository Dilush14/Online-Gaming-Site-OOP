package com.oop.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.oop.model.Player;
import com.oop.util.DBConnection;

public class PlayerServiceImpl implements PlayerService {
	/** Initialize logger */
	public static final Logger log = Logger.getLogger(PlayerService.class.getName());

	private static Connection connection;

	private PreparedStatement preparedStatement;

	public void addPlayer(Player player) {
		
		try {
			connection = DBConnection.getDBConnection();
			/*
			 * Query is available in playerQuery.xml file and use
			 * insert_player key to extract value of it
			 */
			preparedStatement = connection
					.prepareStatement("insert into player (id, name, gender, email, phoneNumber) values (?, ?, ?, ?, ?)");
			connection.setAutoCommit(false);
			
			//Generate player IDs
			
			preparedStatement.setString(1, player.getId());
			preparedStatement.setString(2, player.getName());
			preparedStatement.setString(3, player.getGender());
			preparedStatement.setString(4, player.getEmail());
			preparedStatement.setString(5, player.getPhoneNumber());
			
			// Add player
			preparedStatement.execute();
			connection.commit();

		} catch (SQLException e) {
			log.log(Level.SEVERE, e.getMessage());
		} finally {
			/*
			 * Close prepared statement and database connectivity at the end of
			 * transaction
			 */
			try {
				if (preparedStatement != null) {
					preparedStatement.close();
				}
				if (connection != null) {
					connection.close();
				}
			} catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
		}
	}

	public Player getPlayerByID(String playerID) {

		return actionOnPlayer(playerID).get(0);
	}
	
	public ArrayList<Player> getPlayer() {
		
		return actionOnPlayer(null);
	}

	public void removePlayer(String playerID) {

		// Before deleting check whether player ID is available
		if (playerID != null && !playerID.isEmpty()) {
			/*
			 * Remove player query will be retrieved from playerQuery.xml
			 */
			try {
				connection = DBConnection.getDBConnection();
				preparedStatement = connection
						.prepareStatement("delete from player where player.id = ?");
				preparedStatement.setString(1, playerID);
				preparedStatement.executeUpdate();
			} catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			} finally {
				/*
				 * Close prepared statement and database connectivity at the end
				 * of transaction
				 */
				try {
					if (preparedStatement != null) {
						preparedStatement.close();
					}
					if (connection != null) {
						connection.close();
					}
				} catch (SQLException e) {
					log.log(Level.SEVERE, e.getMessage());
				}
			}
		}
	}

	private ArrayList<Player> actionOnPlayer(String playerID) {

		ArrayList<Player> playerList = new ArrayList<Player>();
		try {
			connection = DBConnection.getDBConnection();
			/*
			 * Before fetching player it checks whether player ID is
			 * available
			 */
			if (playerID != null && !playerID.isEmpty()) {
				/*
				 * Get player by ID query will be retrieved from
				 * playerQuery.xml
				 */
				preparedStatement = connection
						.prepareStatement("select * from player where player.id = ?");
				preparedStatement.setString(1, playerID);
			}
			/*
			 * If player ID is not provided for get player option it display
			 * all players
			 */
			else {
				preparedStatement = connection
						.prepareStatement("select * from player");
			}
			ResultSet resultSet = preparedStatement.executeQuery();

			while (resultSet.next()) {
				Player player = new Player();
				player.setId(resultSet.getString(1));
				player.setName(resultSet.getString(2));
				player.setGender(resultSet.getString(3));
				player.setEmail(resultSet.getString(4));
				player.setPhoneNumber(resultSet.getString(5));
				playerList.add(player);
			}

		} catch (SQLException e) {
			log.log(Level.SEVERE, e.getMessage());
		} finally {
			/*
			 * Close prepared statement and database connectivity at the end of
			 * transaction
			 */
			try {
				if (preparedStatement != null) {
					preparedStatement.close();
				}
				if (connection != null) {
					connection.close();
				}
			} catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			}
		}
		return playerList;
	}

	public void updatePlayer(Player player) {
		try {
				connection = DBConnection.getDBConnection();
				preparedStatement = connection
						.prepareStatement("update player set name = ?, gender = ?, email = ?, phoneNumber = ? where id = ?");
				
				preparedStatement.setString(1, player.getName());
				preparedStatement.setString(2, player.getGender());
				preparedStatement.setString(3, player.getEmail());
				preparedStatement.setString(4, player.getPhoneNumber());
				preparedStatement.setString(5, player.getId());
				preparedStatement.executeUpdate();

			} catch (SQLException e) {
				log.log(Level.SEVERE, e.getMessage());
			} finally {
				
				try {
					if (preparedStatement != null) {
						preparedStatement.close();
					}
					if (connection != null) {
						connection.close();
					}
				} catch (SQLException e) {
					log.log(Level.SEVERE, e.getMessage());
				}
			}
		}
	
}
