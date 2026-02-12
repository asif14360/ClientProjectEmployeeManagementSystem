package com.asif.springboot.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;
import com.asif.springboot.repository.EmployeeRepository;

@Service
public class EmployeeService {
	@Autowired
	EmployeeRepository employeeRepository;
	
	 public String generateEmployeeId() {
	        String lastId = employeeRepository.findLastEmpId();

	        if (lastId == null) {
	            return "EMP-001";
	        }

	        // lastId = "JTC-005" → extract number
	        int num = Integer.parseInt(lastId.split("-")[1]);
	        num++;

	        return String.format("EMP-%03d", num);  // 3 digit padding
	    }

	 public Employee addEmp(Employee emp) {
		return employeeRepository.save(emp);
	 }

	 public List<Employee> getAllEmployee() {
		// TODO Auto-generated method stub
		return employeeRepository.findAll();
	 }

	
	public Employee getEmployeeById(String employeeId) {
		// TODO Auto-generated method stub
		return employeeRepository.findById(employeeId).orElse(null);
	 }

	 public boolean emailExists(String email) {
	        return employeeRepository.existsByEmployeeEmail(email);
	    }

	 public List<String> getAllEmployeeIds() {
		// TODO Auto-generated method stub
		return employeeRepository.findAllEmployeeIds();
	 }
	 public void updateEmployee(Employee updatedEmp) {
		    Employee emp = employeeRepository.findById(updatedEmp.getEmployeeId()).orElse(null);
		    if (emp != null) {
		        emp.setEmployeeName(updatedEmp.getEmployeeName());
		        emp.setEmployeeDept(updatedEmp.getEmployeeDept());
		        emp.setEmployeeEmail(updatedEmp.getEmployeeEmail());
		        emp.setEmployeePhone(updatedEmp.getEmployeePhone());
		        emp.setEmployeeDateOfJoining(updatedEmp.getEmployeeDateOfJoining());
		        emp.setProject(updatedEmp.getProject());
		        employeeRepository.save(emp);
		    }
		}

	 public void deleteEmployee(Employee emp) {
		employeeRepository.deleteById(emp.getEmployeeId());
	 }

	 public List<Employee> findByProjectIsNull() {
		// TODO Auto-generated method stub
		return employeeRepository.findByProjectIsNull();
	 }

	 public List<Employee> findByProjectIsNotNull() {
		// TODO Auto-generated method stub
		return employeeRepository.findByProjectIsNotNull();
	 }

	 public List<Employee> searchEmployees(String empId, String empEmail, LocalDate fromDate, LocalDate toDate) {
		List<Employee> list=new ArrayList<>();
		Employee emp=new Employee();
		if(empId!=null&& !empId.trim().isEmpty())
		{
			emp=employeeRepository.findById(empId).orElse(null);
			 if (emp != null) list.add(emp);
		}
		else if(empEmail!=null && !empEmail.trim().isEmpty())
		{
			emp=employeeRepository.findByEmployeeEmail(empEmail).orElse(null);
			 if (emp != null) list.add(emp);
		}
		else if(fromDate!=null && toDate!=null)
		{
			list =employeeRepository.findByEmployeeDateOfJoiningBetween(fromDate,toDate);
			
	 }
		
		return list;
	 }

	 public List<Employee> getAllEmployeesSorted(String sortBy, String direction) {
		 Sort sort = direction.equalsIgnoreCase("asc") ? 
                 Sort.by(sortBy).ascending() : 
                 Sort.by(sortBy).descending();
    return employeeRepository.findAll(sort);
	 }

	 public Employee findById(String empId) {
		// TODO Auto-generated method stub
		return employeeRepository.findById(empId).orElse(null);
	 }

	 public List<Employee> findEmployeeByProject(Project project) {
		// TODO Auto-generated method stub
		return employeeRepository.findEmployeeByProject(project);
	 }

	 public Employee findEmployeeById(String empId) {
		// TODO Auto-generated method stub
		return employeeRepository.findById(empId).orElse(null) ;
	 }
	 
	 public List<Employee> findByClientId(String clientId) {
	        return employeeRepository.findByClientId(clientId);
	    }
}
