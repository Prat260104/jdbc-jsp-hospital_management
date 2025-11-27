package com.hospital.dao;

import com.hospital.model.Department;
import com.hospital.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DepartmentDAO {

    // Add new department
    public boolean addDepartment(Department department) throws SQLException {
        String query = "INSERT INTO departments (name, description) VALUES (?, ?)";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, department.getName());
            pstmt.setString(2, department.getDescription());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Get department by ID
    public Department getDepartmentById(int id) throws SQLException {
        String query = "SELECT * FROM departments WHERE id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return extractDepartmentFromResultSet(rs);
                }
            }
        }
        return null;
    }

    // Get all departments
    public List<Department> getAllDepartments() throws SQLException {
        List<Department> departments = new ArrayList<>();
        String query = "SELECT * FROM departments ORDER BY name";
        
        try (Connection conn = DBConnection.getDBConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                departments.add(extractDepartmentFromResultSet(rs));
            }
        }
        return departments;
    }

    // Update department
    public boolean updateDepartment(Department department) throws SQLException {
        String query = "UPDATE departments SET name = ?, description = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, department.getName());
            pstmt.setString(2, department.getDescription());
            pstmt.setInt(3, department.getId());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Delete department
    public boolean deleteDepartment(int id) throws SQLException {
        String query = "DELETE FROM departments WHERE id = ?";
        
        try (Connection conn = DBConnection.getDBConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

    // Get department count
    public int getDepartmentCount() throws SQLException {
        String query = "SELECT COUNT(*) as count FROM departments";
        
        try (Connection conn = DBConnection.getDBConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }

    // Helper method to extract Department from ResultSet
    private Department extractDepartmentFromResultSet(ResultSet rs) throws SQLException {
        Department department = new Department();
        department.setId(rs.getInt("id"));
        department.setName(rs.getString("name"));
        department.setDescription(rs.getString("description"));
        return department;
    }
}
