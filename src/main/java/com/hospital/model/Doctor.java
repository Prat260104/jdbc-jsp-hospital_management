package com.hospital.model;

public class Doctor {
    private int id;
    private int userId;
    private String name;
    private String specialization;
    private String phone;
    private int departmentId;
    private String departmentName; // For display purposes
    private String qualification;
    private int experience;

    // Constructors
    public Doctor() {
    }

    public Doctor(int id, int userId, String name, String specialization, String phone, 
                  int departmentId, String qualification, int experience) {
        this.id = id;
        this.userId = userId;
        this.name = name;
        this.specialization = specialization;
        this.phone = phone;
        this.departmentId = departmentId;
        this.qualification = qualification;
        this.experience = experience;
    }

    public Doctor(int userId, String name, String specialization, String phone, 
                  int departmentId, String qualification, int experience) {
        this.userId = userId;
        this.name = name;
        this.specialization = specialization;
        this.phone = phone;
        this.departmentId = departmentId;
        this.qualification = qualification;
        this.experience = experience;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSpecialization() {
        return specialization;
    }

    public void setSpecialization(String specialization) {
        this.specialization = specialization;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public int getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(int departmentId) {
        this.departmentId = departmentId;
    }

    public String getDepartmentName() {
        return departmentName;
    }

    public void setDepartmentName(String departmentName) {
        this.departmentName = departmentName;
    }

    public String getQualification() {
        return qualification;
    }

    public void setQualification(String qualification) {
        this.qualification = qualification;
    }

    public int getExperience() {
        return experience;
    }

    public void setExperience(int experience) {
        this.experience = experience;
    }

    @Override
    public String toString() {
        return "Doctor{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", specialization='" + specialization + '\'' +
                ", phone='" + phone + '\'' +
                ", departmentId=" + departmentId +
                ", qualification='" + qualification + '\'' +
                ", experience=" + experience +
                '}';
    }
}
