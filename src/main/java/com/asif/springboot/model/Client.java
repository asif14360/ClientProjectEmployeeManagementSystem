package com.asif.springboot.model;
import java.time.LocalDate;
import java.util.List;
import jakarta.persistence.*;

@Entity
@Table
public class Client {
    @Id
    @Column(name = "clientId")
    private String clientId;

    private String clientName;
    private LocalDate relationshipDate;

   
   @OneToMany(mappedBy = "client", fetch = FetchType.EAGER, cascade = CascadeType.ALL,orphanRemoval = true)
    private List<ContactPerson> contactPersons;
   @OneToMany(mappedBy = "client", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
   private List<Project> projects;

    public List<Project> getProjects() {
	return projects;
}

   public void setProjects(List<Project> projects) {
	this.projects = projects;
   }

	// Getters and setters
    public String getClientId() {
        return clientId;
    }

    public void setClientId(String clientId) {
        this.clientId = clientId;
    }

    public String getClientName() {
        return clientName;
    }

    public void setClientName(String name) {
        this.clientName = name;
    }

    public LocalDate getRelationshipDate() {
        return relationshipDate;
    }

    public void setRelationshipDate(LocalDate relationshipDate) {
        this.relationshipDate = relationshipDate;
    }

    public List<ContactPerson> getContactPersons() {
        return contactPersons;
    }

    public void setContactPersons(List<ContactPerson> contactPersons) {
        this.contactPersons = contactPersons;
    }

    public Client() {}
}
