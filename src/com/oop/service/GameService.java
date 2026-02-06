package com.oop.service;

import java.util.ArrayList;

import com.oop.model.Game;

public interface GameService {

	public void addGame(Game game);
	public Game getGameByID(String gameID);
	public void removeGame(String gameID);
	public ArrayList<Game> getGame();
	public void updateGame(Game game);
}