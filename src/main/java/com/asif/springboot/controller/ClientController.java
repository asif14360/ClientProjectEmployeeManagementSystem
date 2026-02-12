package com.asif.springboot.controller;

import com.asif.springboot.model.Client;
import com.asif.springboot.model.ContactPerson;
import com.asif.springboot.model.Project;
import com.asif.springboot.service.ClientService;
import com.asif.springboot.service.ProjectService;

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


@Controller
@RequestMapping("/client")
public class ClientController {

	@Autowired
    ClientService clientService;
	@Autowired
	ProjectService projectService;

	@GetMapping("/add")
	public String add(Model model) {
		String clientId=clientService.generateClientId();
		model.addAttribute("clientId",clientId);
		 model.addAttribute("contentPage", "client/addClient.jsp");
		return "adminDashboard";
	}
	 
	 @PostMapping("/addClient")
	    public String addClient(@ModelAttribute Client client) {
		 if(client.getContactPersons() != null) {
		        for(ContactPerson cp : client.getContactPersons()) {
		            cp.setClient(client);
		        }
		    }
	        clientService.addClient(client);
	        return "redirect:/client/showClients"; 
	    }

	    
	    @GetMapping("/showClients")
	    public String showClients(Model model) {
	    	List<Client> clients=clientService.getAllClients();
	    		
	    	System.out.println(clients);
	        model.addAttribute("clients", clients);
	        model.addAttribute("contentPage", "client/showClients.jsp");
	        return "adminDashboard";
	    }
	   /* @GetMapping("updateDeleteClient")
	    public String UpdateDelete(Model model)
	    {
	    	List<String> clientIds=clientService.getAllClientIds();
	    	if(clientIds.isEmpty())
	    	{
	    		model.addAttribute("errorMsg","No client is available at this time");
	    	}
	    	model.addAttribute("clientIds",clientIds);
	    	model.addAttribute("contentPage", "client/updateDeleteClient.jsp");
	    	return "adminDashboard";
	    }
	    @PostMapping("updateDeleteClient")
	    public String UpdateDeletePost(@RequestParam String clientId,Model model)
	    {
	    	Client client=clientService.getClientById(clientId);
	    	if(client!=null)
	    	model.addAttribute("client",client);
	    	else
	    		model.addAttribute("errorMsg","Client Does not exist!!!");
	    	model.addAttribute("contentPage", "client/updateDeleteClient.jsp");
	    	return "adminDashboard";
	    }*/
	    @GetMapping("/updateDeleteClient")
	    public String loadClientForm(@RequestParam(value = "clientId", required = false) String clientId,
	                                 Model model) {
	        List<String> clientIds = clientService.getAllClientIds();
	        model.addAttribute("clientIds", clientIds);

	        if (clientId != null && !clientId.isEmpty()) {
	            Client client = clientService.getClientById(clientId);
	            model.addAttribute("client", client);
	        }
	        model.addAttribute("contentPage", "client/updateDeleteClient.jsp");
	    	return "adminDashboard";
	    }
	    @PostMapping("deleteClient")
	    public String deleteclient(@RequestParam String clientId,Model model,RedirectAttributes attributes)
	    {
	    	clientService.deleteClientById(clientId);
	    	attributes.addFlashAttribute("successMsg", "Client deleted successfully!");
	    	 return "redirect:/client/showClients"; 
	    }
	    @PostMapping("/updateClient")
	    public String updateClient(@ModelAttribute Client client, Model model,RedirectAttributes attributes) {
	        clientService.updateClient(client);
	      
	        attributes.addFlashAttribute("successMsg", "Client updated successfully!");
	    	 return "redirect:/client/showClients"; 
	    }
	    
	    @GetMapping("/clientProjects")
	    public String loadClientProjectForm(@RequestParam(value = "clientId", required = false) String clientId,
	                                 Model model) {
	        List<String> clientIds = clientService.getAllClientIds();
	        model.addAttribute("clientIds", clientIds);

	        if (clientId != null && !clientId.isEmpty()) {
	            List<Project> projects = projectService.getProjectByClientId(clientId);
	            model.addAttribute("projects", projects);
	            model.addAttribute("selectedClientId", clientId);
	        }
	        model.addAttribute("contentPage", "client/clientProjects.jsp");
	    	return "adminDashboard";
	    }
}
