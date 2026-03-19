package com.placement.model;

public class Application {
    private int applicationId;
    private int studentId;
    private int opportunityId;
    private String studentName; // For display
    private String opportunityTitle; // For display
    private String companyName; // For display
    private String applicationDate;
    private String status; // Applied, Shortlisted, Selected, Rejected
    
    // Constructors
    public Application() {}
    
    public Application(int studentId, int opportunityId) {
        this.studentId = studentId;
        this.opportunityId = opportunityId;
        this.status = "Applied";
    }
    
    // Getters and Setters
    public int getApplicationId() { return applicationId; }
    public void setApplicationId(int applicationId) { this.applicationId = applicationId; }
    
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    
    public int getOpportunityId() { return opportunityId; }
    public void setOpportunityId(int opportunityId) { this.opportunityId = opportunityId; }
    
    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    
    public String getOpportunityTitle() { return opportunityTitle; }
    public void setOpportunityTitle(String opportunityTitle) { this.opportunityTitle = opportunityTitle; }
    
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }
    
    public String getApplicationDate() { return applicationDate; }
    public void setApplicationDate(String applicationDate) { this.applicationDate = applicationDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}