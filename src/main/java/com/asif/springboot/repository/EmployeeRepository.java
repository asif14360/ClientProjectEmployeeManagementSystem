package com.asif.springboot.repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;

public interface EmployeeRepository extends JpaRepository<Employee, String> {
	@Query(value = "SELECT employee_id FROM employee ORDER BY employee_id DESC LIMIT 1", nativeQuery = true)
    String findLastEmpId();

	public boolean existsByEmployeeEmail(String email) ;

	@Query("SELECT e.employeeId FROM Employee e")
	List<String> findAllEmployeeIds();

	List<Employee> findByProjectIsNull();

	List<Employee> findByProjectIsNotNull();

	Optional<Employee> findByEmployeeEmail(String empEmail);

	List<Employee> findByEmployeeDateOfJoiningBetween(LocalDate fromDate, LocalDate toDate);

	List<Employee> findEmployeeByProject(Project project);

	 @Query("SELECT e FROM Employee e WHERE e.project.client.clientId = :clientId")
	    List<Employee> findByClientId(@Param("clientId") String clientId);
	

}
