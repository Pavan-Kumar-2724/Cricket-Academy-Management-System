package com.nit.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional; // <-- ADD THIS IMPORT

import com.nit.entity.Cricketer;
import com.nit.repositoy.CricketerRepository;

@Service
@Transactional 
public class CricketerServiceImp implements CricketerService {
	
	@Autowired
	private CricketerRepository repository;

    @Override
    public Cricketer saveCricketer(Cricketer cricketer) {
        return repository.save(cricketer);
    }

	@Override
	public List<Cricketer> getAllCricketers() {
		return repository.findAll();
	}

	@Override
	public Cricketer getCricketerById(Integer id) {
		return repository.findById(id).orElse(null);
	}

	@Override
	public Cricketer updateCricketer(Cricketer c) {	
		return repository.save(c);
	}

	@Override
	public void deleteCricketer(Integer id) {
		repository.deleteById(id);
	}
	@Override
	public Long getTotalPlayers() {
	    return repository.totalPlayers();
	}

	@Override
	public Integer getTotalRuns() {
	    return repository.totalRuns();
	}

	@Override
	public Integer getTotalWickets() {
	    return repository.totalWickets();
	}

	@Override
	public Integer getTotalMatches() {
	    return repository.totalMatches();
	}
	public List<Cricketer> searchPlayersByName(String name) {
	    return repository.findByPlayerNameContainingIgnoreCase(name);
	}
}