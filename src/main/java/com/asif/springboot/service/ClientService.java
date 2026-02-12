package com.asif.springboot.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.asif.springboot.model.Client;
import com.asif.springboot.model.ContactPerson;
import com.asif.springboot.model.Employee;
import com.asif.springboot.model.Project;
import com.asif.springboot.repository.ClientRepository;
import com.asif.springboot.repository.EmployeeRepository;
import com.asif.springboot.repository.ProjectRepository;


@Service
public class ClientService {

    @Autowired
    ClientRepository clientRepository;
    @Autowired
    ProjectRepository projectRepository;
    @Autowired
    EmployeeRepository employeeRepository;

    public String generateClientId() {
        String lastId = clientRepository.findLastClientId();

        if (lastId == null) {
            return "CLIENT-001";
        }

        // lastId = "JTC-005" → extract number
        int num = Integer.parseInt(lastId.split("-")[1]);
        num++;

        return String.format("CLIENT-%03d", num);  // 3 digit padding
    }

	

    public Client addClient(Client client) {
        if (client.getClientId() == null || client.getClientId().isEmpty()) {
            client.setClientId(generateClientId());
        }

        // Set parent reference for all contactPersons
        if (client.getContactPersons() != null) {
            for (ContactPerson cp : client.getContactPersons()) {
                cp.setClient(client);
            }
        }

        return clientRepository.save(client);
    }

	public List<Client> getAllClients() {
		return clientRepository.findAll();
	}



	public List<String> getAllClientIds() {
		// TODO Auto-generated method stub
		return clientRepository.findAllClientIds();
	}



	public Client getClientById(String clientId) {
		// TODO Auto-generated method stub
		return clientRepository.findById(clientId).orElse(null);
	}



	public void deleteClientById(String clientId) {
		List<Project> projects=projectRepository.findProjectsByClientClientId(clientId);
		if(!projects.isEmpty())
		{
			for(Project p:projects)
			{
				List<Employee> employees=employeeRepository.findEmployeeByProject(p);
				if(!employees.isEmpty())
				for(Employee e:employees)
				{
					e.setProject(null);
					employeeRepository.save(e);
				}
				projectRepository.delete(p);
			}
			clientRepository.deleteById(clientId);
		}
		else
		clientRepository.deleteById(clientId);
	}
	
	public void updateClient(Client client) {
	    // Set the parent reference in each ContactPerson
	    if (client.getContactPersons() != null) {
	        for (ContactPerson cp : client.getContactPersons()) {
	            cp.setClient(client);  // <<< This is necessary!
	        }
	    }
	    clientRepository.save(client);
	}
}


