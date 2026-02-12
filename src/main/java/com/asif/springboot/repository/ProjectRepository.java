package com.asif.springboot.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.asif.springboot.model.Project;

@Repository
public interface ProjectRepository extends JpaRepository<Project, String> {
	@Query(value = "SELECT Project_id FROM Project ORDER BY Project_id DESC LIMIT 1", nativeQuery = true)
	String findLastProjectId();

	 @Query("SELECT p.projectId FROM Project p")
	    List<String> findAllProjectIds();

	 List<Project> findProjectsByClientClientId(String clientId);

	

}
