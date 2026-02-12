package com.asif.springboot.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.asif.springboot.model.Client;
import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;

import com.asif.springboot.service.ClientService;
import com.asif.springboot.service.EmployeeService;
import com.asif.springboot.service.ProjectService;

@Controller
@RequestMapping("/project")
public class ProjectController {
	@Autowired
	ClientService clientService;
	@Autowired
	ProjectService projectService;
	@Autowired
	EmployeeService employeeService;
	@GetMapping("/add")
	public String addProject(Model model)
	{
		List<Client> clients= clientService.getAllClients();
		String projectId=projectService.generateProjectId();
		model.addAttribute("projectId",projectId);
		model.addAttribute("clients",clients);
		
		model.addAttribute("contentPage","project/addProject.jsp");
		return "adminDashboard";
	}
	@PostMapping("/saveProject")
	public String saveProject(@ModelAttribute Project project,Model model)
	{
		projectService.addProject(project);
		model.addAttribute("contentPage","project/viewProjects.jsp");
		return "redirect:/project/viewProjects";
		
	}
	@GetMapping("/viewProjects")
	public String viewProjects(Model model)
	{
		List<Project> projects=projectService.getAllProjects();
		model.addAttribute("projects",projects);
		model.addAttribute("contentPage","project/viewProjects.jsp");
		return "adminDashboard";
	}
	@GetMapping("/search")
	public String search(@RequestParam(required = false) String projectId, Model model)
	{

		if (projectId != null && !projectId.isEmpty()) 
		{
			
			Project project = projectService.findById(projectId);

			if (project != null) {
				model.addAttribute("project", project);
			}
			else 
				model.addAttribute("errorMsg","Project does not exists with ID "+projectId);
	
			
		}
		model.addAttribute("contentPage","project/searchProject.jsp");
		return "adminDashboard";
		
	}
	
	@GetMapping("/viewClientInfo")
	public String viewClilentInfo(@RequestParam(required = false) String projectId, Model model)
	{

		if (projectId != null && !projectId.isEmpty()) 
		{
			Project project=projectService.findById(projectId);
			

			if (project != null) {
				Client client=project.getClient();
				model.addAttribute("client", client);
			}
			else 
				model.addAttribute("errorMsg","Project does not exists with ID "+projectId);
		}
		model.addAttribute("contentPage","project/viewClientByProjectId.jsp");
		return "adminDashboard";
		
	}
	@GetMapping("projectEmployees")
	public String projectEmployees(@RequestParam(required = false) String projectId,Model model)
	{
		if (projectId != null && !projectId.isEmpty()) 
		{
			Project project=projectService.findById(projectId);
			if (project != null) {
				List<Employee> employees=employeeService.findEmployeeByProject(project);
				if(employees.isEmpty())
					model.addAttribute("errorMsg","No employee is assigned to "+projectId);
				else
				{
				model.addAttribute("employees", employees);
				model.addAttribute("project",project);
				}
			}
			else 
				model.addAttribute("errorMsg","Project does not exists with ID "+projectId);
		}
		model.addAttribute("contentPage","project/viewEmployees.jsp");
		return "adminDashboard";
		
	}
	@GetMapping("updateDeleteProject")
	public String updateDelete(Model model)
	{
		List<String> projectIds=projectService.findAllProjectIds();
		if(projectIds.isEmpty())
			model.addAttribute("errorMsg", "There is no project available at this time");
		else
		{
		model.addAttribute("projectIds",projectIds);
		
		}
		model.addAttribute("contentPage","project/updateDeleteProject.jsp");
		return "adminDashboard";
	}
	@PostMapping("updateDeleteProject")
	public String updateDelete(Model model,@RequestParam String projectId)
	{
		
		if (projectId != null && !projectId.isEmpty()) {
            Project project = projectService.getProjectById(projectId);
            if(project!=null)
            model.addAttribute("project", project);
            else
            	model.addAttribute("errorMsg","There is no Project with Id "+projectId);
        }
		else 
			model.addAttribute("errorMsg","Provide Project Id");
		model.addAttribute("contentPage","project/updateDeleteProject.jsp");
		return "adminDashboard";
	}
	@PostMapping("deleteProject")
	public String delete(Model model,@ModelAttribute Project project,RedirectAttributes attributes)
	{
		projectService.deleteProject(project);
		attributes.addFlashAttribute("successMsg","Project Deleted Successfully");
		return "redirect:/project/viewProjects";
	}
	
	@PostMapping("updateProject")
	public String update(Model model, @ModelAttribute Project project, RedirectAttributes attributes) {
	    if (project.getStartDate() != null && project.getEndDate() != null) {
	        if (project.getStartDate().isAfter(project.getEndDate())
	                || project.getStartDate().isEqual(project.getEndDate())) {
	            
	            model.addAttribute("errorMsg", "Start Date must be earlier than End Date!");

	         
	            List<String> projectIds = projectService.findAllProjectIds();
	            model.addAttribute("projectIds", projectIds);

	           
	            model.addAttribute("project", project);

	            model.addAttribute("contentPage", "project/updateDeleteProject.jsp");
	            return "adminDashboard"; 
	        }
	    }

	    projectService.updateProject(project);
	    attributes.addFlashAttribute("successMsg", "Project Updated Successfully");
	    return "redirect:/project/viewProjects";
	}

}

