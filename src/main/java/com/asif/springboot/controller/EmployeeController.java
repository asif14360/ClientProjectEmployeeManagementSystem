package com.asif.springboot.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;
import com.asif.springboot.service.EmployeeService;
import com.asif.springboot.service.ProjectService;

@Controller
@RequestMapping("/employee")
public class EmployeeController {
	@Autowired
	EmployeeService employeeService;
	@Autowired
	ProjectService projectService;

	@GetMapping("/addEmployee")
	public String add(Model model) {
		model.addAttribute("employeeId", employeeService.generateEmployeeId());
		model.addAttribute("contentPage", "employee/addEmployee.jsp");
		return "adminDashboard";
	}

	@PostMapping("/addEmployee")
	public String saveEmp(@ModelAttribute Employee emp) {
		employeeService.addEmp(emp);
		return "redirect:/employee/showEmployees";
	}

	@GetMapping("/showEmployees")
	public String showEmployees(@RequestParam(defaultValue = "employeeId") String sortBy,
			@RequestParam(defaultValue = "asc") String direction, Model model) {
		List<Employee> employees = employeeService.getAllEmployeesSorted(sortBy, direction);
		model.addAttribute("list", employees);
		model.addAttribute("contentPage", "employee/showEmployees.jsp");
		return "adminDashboard";
	}

	@GetMapping("/search")
	public String search(Model model) {

		model.addAttribute("contentPage", "employee/searchEmployee.jsp");
		return "adminDashboard";

	}

	@GetMapping("/searchEmployee")
	public String searchEmployee(@RequestParam(required = false) String empId,
			@RequestParam(required = false) String empEmail,
			@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fromDate,
			@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate toDate,
			Model model) {
		List<Employee> employees = employeeService.searchEmployees(empId, empEmail, fromDate, toDate);
		model.addAttribute("employees", employees);

		model.addAttribute("searched", true);
		model.addAttribute("contentPage", "employee/searchEmployee.jsp");
		return "adminDashboard";

	}

	@PostMapping("/getEmployeeById")
	public String getEmployeeById(@RequestParam("employeeId") String employeeId, Model model) {
		Employee emp = employeeService.getEmployeeById(employeeId);
		if (emp == null)
			model.addAttribute("errorMsg", "Employee not found with ID: " + employeeId);
		else
			model.addAttribute("emp", emp);
		model.addAttribute("contentPage", "employee/searchEmployee.jsp");
		return "adminDashboard";

	}

	@PostMapping("/checkEmail")
	@ResponseBody
	public ResponseEntity<Boolean> checkEmail(@RequestParam("email") String email) {

		boolean exists = employeeService.emailExists(email);
		return ResponseEntity.ok(exists);
	}

	@GetMapping("/getEmployeeById")
	@ResponseBody
	public Employee getEmployeeById(@RequestParam String employeeId) {
		return employeeService.getEmployeeById(employeeId);
	}

	@GetMapping("/update")
	public String update(Model model) {
		List<String> ids = employeeService.getAllEmployeeIds();
		model.addAttribute("ids", ids);
		model.addAttribute("contentPage", "employee/updateEmployee.jsp");
		return "adminDashboard";

	}

	@PostMapping("/updateEmployee")
	public String UpdateEmp(@ModelAttribute Employee emp, Model model, RedirectAttributes attributes) {
		// Employee emp=employeeService.getEmployeeById(employeeId);

		if (emp != null) {
			employeeService.updateEmployee(emp);
			attributes.addFlashAttribute("successMsg", "Employee updated successfully");
			return "redirect:/employee/showEmployees";
		} else {

			attributes.addFlashAttribute("errorMsg", "error in updating employee");
			return "redirect:/employee/update";

		}
	}

	@GetMapping("/delete")
	public String deleteEmp(@RequestParam String employeeId, Model model, RedirectAttributes attributes) {
		Employee emp = employeeService.getEmployeeById(employeeId);

		if (emp != null) {
			employeeService.deleteEmployee(emp);
			attributes.addFlashAttribute("successMsg", "Employee Deleted successfully");
			return "redirect:/employee/showEmployees";
		} else {

			attributes.addFlashAttribute("errorMsg", "error in Deleting employee");
			return "redirect:/employee/update";

		}
	}

	@GetMapping("/assignProject")
	public String assignProject(Model model, RedirectAttributes redirectAttributes) {
		List<Employee> list = employeeService.findByProjectIsNull();
		List<Project> projects = projectService.getAllProjects();
		model.addAttribute("projects", projects);
		model.addAttribute("list", list);
		model.addAttribute("contentPage", "employee/assignProject.jsp");
		return "adminDashboard";
	}

	@PostMapping("/assignProject")
	public String assign(Model model, RedirectAttributes redirectAttributes, @RequestParam String employeeId,
			@RequestParam String projectId) {
		Employee emp = employeeService.getEmployeeById(employeeId);
		Project project = projectService.getProjectById(projectId);
		emp.setProject(project);
		employeeService.updateEmployee(emp);

		redirectAttributes.addFlashAttribute("successMsg", "Project Assigned Successfully");

		return "redirect:/employee/showEmployees";
	}

	@GetMapping("/releaseProject")
	public String releaseProject(Model model, RedirectAttributes redirectAttributes) {
		List<Employee> list = employeeService.findByProjectIsNotNull();
		if (list.isEmpty()) {
			redirectAttributes.addFlashAttribute("errorMsg", "No Employee is available to release");
			return "redirect:/employee/showEmployees";
		}
		model.addAttribute("list", list);
		model.addAttribute("contentPage", "employee/releaseProject.jsp");
		return "adminDashboard";
	}

	@PostMapping("/releaseEmployeeProject")
	public String releaseEmployeeProject(Model model, RedirectAttributes redirectAttributes,
			@RequestParam String employeeId) {
		Employee emp = employeeService.getEmployeeById(employeeId);
		emp.setProject(null);

		employeeService.updateEmployee(emp);

		redirectAttributes.addFlashAttribute("successMsg", "Employee released from Project Successfully");

		return "redirect:/employee/showEmployees";
	}

	@GetMapping("/projectDetails")
	public String projectDetails(Model model) {
		List<String> ids = employeeService.getAllEmployeeIds();
		model.addAttribute("ids", ids);
		model.addAttribute("contentPage", "employee/getProjectDetails.jsp");
		return "adminDashboard";

	}

	@PostMapping("/getProjectDetails")
	public String getProjectDetails(@RequestParam String employeeId,Model model) {
		Employee emp = employeeService.findById(employeeId);
		if(emp==null)
			model.addAttribute("errorMsg","Employee does not exist with id "+employeeId);
		else
		{
		Project project=emp.getProject();
		
		if(project==null)
			model.addAttribute("errorMsg","Employee is not Assigned with any Project ");
		else
		{
			model.addAttribute("project",project);
			model.addAttribute("employeeId",employeeId);
		}
		}
		model.addAttribute("contentPage", "employee/getProjectDetails.jsp");
		return "adminDashboard";

	}
	
	@GetMapping("/benchEmployee")
	public String benchEmployee( Model model) {
		List<Employee> employees = employeeService.findByProjectIsNull();
		if(employees.isEmpty())
			model.addAttribute("errorMsg","There is no employee on bench");
		else
		model.addAttribute("list", employees);
		model.addAttribute("contentPage", "employee/employeeOnBench.jsp");
		return "adminDashboard";
	}
}
