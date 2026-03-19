package com.placement.model;

public class Student {
    private int studentId;
    private String name;
    private String email;
    private String password;
    private String course;
    private int year;
    private String department;
    private String phone;
    private String address;
    private String resumePath;
    private String status;
    private String createdAt;
    
    // Constructors
    public Student() {}
    
    public Student(String name, String email, String password, String course, 
                   int year, String department, String phone, String address) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.course = course;
        this.year = year;
        this.department = department;
        this.phone = phone;
        this.address = address;
        this.status = "pending";
    }
    
    // GETTERS AND SETTERS - These were missing!
    
    public int getStudentId() { 
        return studentId; 
    }
    public void setStudentId(int studentId) { 
        this.studentId = studentId; 
    }
    
    public String getName() { 
        return name; 
    }
    public void setName(String name) { 
        this.name = name; 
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
    
    public String getCourse() { 
        return course; 
    }
    public void setCourse(String course) { 
        this.course = course; 
    }
    
    public int getYear() { 
        return year; 
    }
    public void setYear(int year) { 
        this.year = year; 
    }
    
    public String getDepartment() { 
        return department; 
    }
    public void setDepartment(String department) { 
        this.department = department; 
    }
    
    public String getPhone() { 
        return phone; 
    }
    public void setPhone(String phone) { 
        this.phone = phone; 
    }
    
    public String getAddress() { 
        return address; 
    }
    public void setAddress(String address) { 
        this.address = address; 
    }
    
    public String getResumePath() { 
        return resumePath; 
    }
    public void setResumePath(String resumePath) { 
        this.resumePath = resumePath; 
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
        return "Student{id=" + studentId + ", name='" + name + "', email='" + email + "', status='" + status + "'}";
    }
}