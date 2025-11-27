package com.hospital.dao;

import com.hospital.model.Doctor;
import com.hospital.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorDAO {

    // Add new doctor
    public boolean addDoctor(Doctor doctor) throws SQLException {
        String query = "INSERT INTO doctors (user_id, name, specialization, phone, department_id, qualification, experience) " +
                      "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, doctor.getUserId());
            pstmt.setString(2, doctor.getName());
            pstmt.setString(3, doctor.getSpecialization());
            pstmt.setString(4, doctor.getPhone());
            pstmt.setInt(5, doctor.getDepartmentId());
            pstmt.setString(6, doctor.getQualification());
            pstmt.setInt(7, doctor.getExperience());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Get doctor by ID
    public Doctor getDoctorById(int id) throws SQLException {
        String query = "SELECT d.*, dept.name as department_name FROM doctors d " +
                      "LEFT JOIN departments dept ON d.department_id = dept.id " +
                      "WHERE d.id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return extractDoctorFromResultSet(rs);
                }
            }
        }
        return null;
    }

    // Get doctor by user ID
    public Doctor getDoctorByUserId(int userId) throws SQLException {
        String query = "SELECT d.*, dept.name as department_name FROM doctors d " +
                      "LEFT JOIN departments dept ON d.department_id = dept.id " +
                      "WHERE d.user_id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, userId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return extractDoctorFromResultSet(rs);
                }
            }
        }
        return null;
    }

    // Get all doctors
    public List<Doctor> getAllDoctors() throws SQLException {
        List<Doctor> doctors = new ArrayList<>();
        String query = "SELECT d.*, dept.name as department_name FROM doctors d " +
                      "LEFT JOIN departments dept ON d.department_id = dept.id " +
                      "ORDER BY d.name";
        
        try (Connection conn = DBConnection.getDBConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                doctors.add(extractDoctorFromResultSet(rs));
            }
        }
        return doctors;
    }

    // Get doctors by department
    public List<Doctor> getDoctorsByDepartment(int departmentId) throws SQLException {
        List<Doctor> doctors = new ArrayList<>();
        String query = "SELECT d.*, dept.name as department_name FROM doctors d " +
                      "LEFT JOIN departments dept ON d.department_id = dept.id " +
                      "WHERE d.department_id = ? ORDER BY d.name";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, departmentId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    doctors.add(extractDoctorFromResultSet(rs));
                }
            }
        }
        return doctors;
    }

    // Update doctor
    public boolean updateDoctor(Doctor doctor) throws SQLException {
        String query = "UPDATE doctors SET name = ?, specialization = ?, phone = ?, " +
                      "department_id = ?, qualification = ?, experience = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, doctor.getName());
            pstmt.setString(2, doctor.getSpecialization());
            pstmt.setString(3, doctor.getPhone());
            pstmt.setInt(4, doctor.getDepartmentId());
            pstmt.setString(5, doctor.getQualification());
            pstmt.setInt(6, doctor.getExperience());
            pstmt.setInt(7, doctor.getId());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Delete doctor
    public boolean deleteDoctor(int id) throws SQLException {
        String query = "DELETE FROM doctors WHERE id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Get doctor count
    public int getDoctorCount() throws SQLException {
        String query = "SELECT COUNT(*) as count FROM doctors";
        
        try (Connection conn = DBConnection.getDBConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }

    // Search doctors by name or specialization
    public List<Doctor> searchDoctors(String keyword) throws SQLException {
        List<Doctor> doctors = new ArrayList<>();
        String query = "SELECT d.*, dept.name as department_name FROM doctors d " +
                      "LEFT JOIN departments dept ON d.department_id = dept.id " +
                      "WHERE d.name LIKE ? OR d.specialization LIKE ? ORDER BY d.name";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            String searchPattern = "%" + keyword + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    doctors.add(extractDoctorFromResultSet(rs));
                }
            }
        }
        return doctors;
    }

    // Helper method to extract Doctor from ResultSet
    private Doctor extractDoctorFromResultSet(ResultSet rs) throws SQLException {
        Doctor doctor = new Doctor();
        doctor.setId(rs.getInt("id"));
        doctor.setUserId(rs.getInt("user_id"));
        doctor.setName(rs.getString("name"));
        doctor.setSpecialization(rs.getString("specialization"));
        doctor.setPhone(rs.getString("phone"));
        doctor.setDepartmentId(rs.getInt("department_id"));
        doctor.setDepartmentName(rs.getString("department_name"));
        doctor.setQualification(rs.getString("qualification"));
        doctor.setExperience(rs.getInt("experience"));
        return doctor;
    }
}
