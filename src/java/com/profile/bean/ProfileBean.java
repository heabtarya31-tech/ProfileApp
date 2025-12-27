package com.profile.bean;

import java.io.Serializable;
import java.sql.Timestamp;

public class ProfileBean implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int id;
    private String studentId;
    private String name;
    private String email;
    private String phone;
    private String programme;
    private String hobby;
    private String address;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Default constructor
    public ProfileBean() {
    }
    
    // Parameterized constructor
    public ProfileBean(String studentId, String name, String email, 
                      String phone, String programme, String hobby, String address) {
        this.studentId = studentId;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.programme = programme;
        this.hobby = hobby;
        this.address = address;
    }
    
    // Getters
    public int getId() {
        return id;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getName() {
        return name;
    }
    
    public String getEmail() {
        return email;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public String getProgramme() {
        return programme;
    }
    
    public String getHobby() {
        return hobby;
    }
    
    public String getAddress() {
        return address;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    // Setters
    public void setId(int id) {
        this.id = id;
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public void setProgramme(String programme) {
        this.programme = programme;
    }
    
    public void setHobby(String hobby) {
        this.hobby = hobby;
    }
    
    public void setAddress(String address) {
        this.address = address;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    @Override
    public String toString() {
        return "ProfileBean{" +
                "id=" + id +
                ", studentId='" + studentId + '\'' +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", programme='" + programme + '\'' +
                ", hobby='" + hobby + '\'' +
                ", address='" + address + '\'' +
                '}';
    }
}