package com.placement.model;

public class Company {
    private int companyId;
    private String companyName;
    private String email;
    private String password;
    private String location;
    private String contactPerson;
    private String contactNo;
    private String profile;
    private String status;
    private String createdAt;
    
    // Constructors
    public Company() {}
    
    public Company(String companyName, String email, String password, String location,
                   String contactPerson, String contactNo, String profile) {
        this.companyName = companyName;
        this.email = email;
        this.password = password;
        this.location = location;
        this.contactPerson = contactPerson;
        this.contactNo = contactNo;
        this.profile = profile;
        this.status = "pending";
    }
    
    // GETTERS AND SETTERS
    
    public int getCompanyId() { 
        return companyId; 
    }
    public void setCompanyId(int companyId) { 
        this.companyId = companyId; 
    }
    
    public String getCompanyName() { 
        return companyName; 
    }
    public void setCompanyName(String companyName) { 
        this.companyName = companyName; 
    }
    
    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }
    
    public String getPassword() { 
        return password; 
    }
    public void setPassword(String password) { 
        this.password = password; 
    }
    
    public String getLocation() { 
        return location; 
    }
    public void setLocation(String location) { 
        this.location = location; 
    }
    
    public String getContactPerson() { 
        return contactPerson; 
    }
    public void setContactPerson(String contactPerson) { 
        this.contactPerson = contactPerson; 
    }
    
    public String getContactNo() { 
        return contactNo; 
    }
    public void setContactNo(String contactNo) { 
        this.contactNo = contactNo; 
    }
    
    public String getProfile() { 
        return profile; 
    }
    public void setProfile(String profile) { 
        this.profile = profile; 
    }
    
    public String getStatus() { 
        return status; 
    }
    public void setStatus(String status) { 
        this.status = status; 
    }
    
    public String getCreatedAt() { 
        return createdAt; 
    }
    public void setCreatedAt(String createdAt) { 
        this.createdAt = createdAt; 
    }
    
    @Override
    public String toString() {
        return "Company{id=" + companyId + ", name='" + companyName + "', email='" + email + "', status='" + status + "'}";
    }
}