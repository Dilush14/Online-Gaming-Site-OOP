package com.oop.service;

import java.util.ArrayList;

import com.oop.model.Player;

public interface PlayerService {
	public void addPlayer(Player player);

	public Player getPlayerByID(String playerID);

	public void removePlayer(String playerID);
	
	public ArrayList<Player> getPlayer();

	public void updatePlayer(Player player);
	
}
