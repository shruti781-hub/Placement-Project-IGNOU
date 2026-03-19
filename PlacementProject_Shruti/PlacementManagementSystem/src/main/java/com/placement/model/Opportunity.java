package com.placement.model;

public class Opportunity {
    private int opportunityId;
    private int companyId;
    private String companyName; // For display
    private String title;
    private String description;
    private String eligibilityCriteria;
    private String lastDate;
    private String type; // Placement or Internship
    private String status;
    private String createdAt;
    
    // Constructors
    public Opportunity() {}
    
    public Opportunity(int companyId, String title, String description, 
                      String eligibilityCriteria, String lastDate, String type) {
        this.companyId = companyId;
        this.title = title;
        this.description = description;
        this.eligibilityCriteria = eligibilityCriteria;
        this.lastDate = lastDate;
        this.type = type;
        this.status = "Open";
    }
    
    // Getters and Setters
    public int getOpportunityId() { return opportunityId; }
    public void setOpportunityId(int opportunityId) { this.opportunityId = opportunityId; }
    
    public int getCompanyId() { return companyId; }
    public void setCompanyId(int companyId) { this.companyId = companyId; }
    
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getEligibilityCriteria() { return eligibilityCriteria; }
    public void setEligibilityCriteria(String eligibilityCriteria) { this.eligibilityCriteria = eligibilityCriteria; }
    
    public String getLastDate() { return lastDate; }
    public void setLastDate(String lastDate) { this.lastDate = lastDate; }
    
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}