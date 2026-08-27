package com.nit.repositoy;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.nit.entity.Cricketer;

public interface CricketerRepository extends JpaRepository<Cricketer, Integer> {

	 @Query("SELECT COUNT(c) FROM Cricketer c")
	    Long totalPlayers();

	    @Query("SELECT COALESCE(SUM(c.runs),0) FROM Cricketer c")
	    Integer totalRuns();

	    @Query("SELECT COALESCE(SUM(c.wickets),0) FROM Cricketer c")
	    Integer totalWickets();

	    @Query("SELECT COALESCE(SUM(c.matches),0) FROM Cricketer c")
	    Integer totalMatches();

		List<Cricketer> findByPlayerNameContainingIgnoreCase(String name);
}