package com.asif.springboot.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "employee")
public class Employee {

    @Id
    @Column(nullable = false, unique = true)
    private String employeeId; 

    @Column(nullable = false)
    private String employeeName;

    @Column(nullable = false)
    private String employeeDept;

    @Column(nullable = false, unique = true)
    private String employeeEmail;

    @Column(nullable = false)
    private String employeePhone;

    @Column(nullable = false)
    private LocalDate employeeDateOfJoining;

    @ManyToOne
    @JoinColumn(name = "project_Id")
    private Project project; // One employee → one project

    public Employee() {
    }

	public String getEmployeeId() {
		return employeeId;
	}

	public void setEmployeeId(String employeeId) {
		this.employeeId = employeeId;
	}

	public String getEmployeeName() {
		return employeeName;
	}

	public void setEmployeeName(String employeeName) {
		this.employeeName = employeeName;
	}

	public String getEmployeeDept() {
		return employeeDept;
	}

	public void setEmployeeDept(String employeeDept) {
		this.employeeDept = employeeDept;
	}

	public String getEmployeeEmail() {
		return employeeEmail;
	}

	public void setEmployeeEmail(String employeeEmail) {
		this.employeeEmail = employeeEmail;
	}

	public String getEmployeePhone() {
		return employeePhone;
	}

	public void setEmployeePhone(String employeePhone) {
		this.employeePhone = employeePhone;
	}

	public LocalDate getEmployeeDateOfJoining() {
		return employeeDateOfJoining;
	}

	public void setEmployeeDateOfJoining(LocalDate employeeDateOfJoining) {
		this.employeeDateOfJoining = employeeDateOfJoining;
	}

	public Project getProject() {
		return project;
	}

	public void setProject(Project project) {
		this.project = project;
	}

    // Getters & Setters
}
