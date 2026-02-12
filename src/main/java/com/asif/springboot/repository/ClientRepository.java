package com.asif.springboot.repository;
import com.asif.springboot.model.Client;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;  
public interface ClientRepository extends JpaRepository<Client, String> {
	
	@Query(value = "SELECT client_id FROM client ORDER BY client_id DESC LIMIT 1", nativeQuery = true)
	String findLastClientId();
	
	@Query("Select c.clientId from Client c")
	List<String> findAllClientIds();


}
