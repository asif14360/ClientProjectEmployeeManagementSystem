package com.asif.springboot.service;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;
import com.asif.springboot.repository.EmployeeRepository;
import com.asif.springboot.repository.ProjectRepository;

@Service
public class ProjectService {
	 @Autowired
	    private ProjectRepository projectRepository;
@Autowired
EmployeeRepository employeeRepository;
	    public String generateProjectId() {
	        String lastId = projectRepository.findLastProjectId();

	        if (lastId == null) {
	            return "PROJECT-001";
	        }

	        // lastId = "JTC-005" → extract number
	        int num = Integer.parseInt(lastId.split("-")[1]);
	        num++;

	        return String.format("PROJECT-%03d", num);  // 3 digit padding
	    }

		

		public Project addProject(Project project) {
			if (project.getProjectId() == null || project.getProjectId().isEmpty()) {
				project.setProjectId(generateProjectId());
	        }
			return projectRepository.save(project);
		}



		public List<Project> getAllProjects() {
			// TODO Auto-generated method stub
			return projectRepository.findAll();
		}



		public Project getProjectById(String projectId) {
			// TODO Auto-generated method stub
			return projectRepository.findById(projectId).orElse(null);
		}



		public Project findById(String projectId) {
			// TODO Auto-generated method stub
			return projectRepository.findById(projectId).orElse(null);
		}



		public List<Project> findAllProject() {
			// TODO Auto-generated method stub
			return projectRepository.findAll();
		}



		public List<String> findAllProjectIds() {
			// TODO Auto-generated method stub
			return projectRepository.findAllProjectIds();
		}



		public void deleteById(String projectId) {
			// TODO Auto-generated method stub
			
		}



		public void deleteProject(Project project) {
			//Project project = projectRepository.findById(projectId).orElse(null);
		    if (project != null) {
		        // Unassign employees
		        List<Employee> employees = employeeRepository.findEmployeeByProject(project);
		        for (Employee emp : employees) {
		            emp.setProject(null);   // break FK link
		            employeeRepository.save(emp);
		        }
		        projectRepository.delete(project);
		    }
		}
		public void updateProject(Project project) {
			if(project!=null)
			{
				List<Employee> employees=employeeRepository.findEmployeeByProject(project);
				for(Employee e :employees)
				{
					e.setProject(null);
					employeeRepository.save(e);
				}
				String projectId=project.getProjectId();
				projectRepository.deleteById(projectId);
				projectRepository.save(project);
				for(Employee e :employees)
				{
					e.setProject(project);
					employeeRepository.save(e);
				}
			}
			
		}



		public List<Project> getProjectByClientId(String clientId) {
			// TODO Auto-generated method stub
			return projectRepository.findProjectsByClientClientId(clientId);
		}



		
}
