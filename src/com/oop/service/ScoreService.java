package com.oop.service;

import java.util.ArrayList;

import com.oop.model.Score;

public interface ScoreService {
	public void addScore(Score score);

	public Score getScoreByID(String scoreID);
	
	public void removeScore(String scoreID);
	
	public ArrayList<Score> getScore();

	public void updateScore(Score score);
}