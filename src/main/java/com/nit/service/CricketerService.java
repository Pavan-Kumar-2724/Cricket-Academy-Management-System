package com.nit.service;

import java.util.List;

import com.nit.entity.Cricketer;

public interface CricketerService {
	
	//save cricketer
	 Cricketer saveCricketer(Cricketer cricketer);
	 
	 //update Cricketer
	 Cricketer updateCricketer(Cricketer crick);
	 
	//get all Cricketer 
	 List<Cricketer> getAllCricketers();
	
	//getCricketer ById
	 Cricketer getCricketerById(Integer Id);
	
	//delete cricketer
	 void deleteCricketer(Integer Id);
	 
	 //get all players
	 Long getTotalPlayers();

	 //get Total runs
	 Integer getTotalRuns();

	 //get total wickets
	 Integer getTotalWickets();

	 //get total matches
	 Integer getTotalMatches();

	 List<Cricketer> searchPlayersByName(String searchKeyword);
	 
	
	
	}
	
	

