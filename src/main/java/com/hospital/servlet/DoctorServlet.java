package com.hospital.servlet;

import com.hospital.dao.DoctorDAO;
import com.hospital.dao.UserDAO;
import com.hospital.model.Doctor;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class DoctorServlet extends HttpServlet {
    private DoctorDAO doctorDAO;
    private UserDAO userDAO;

    @Override
    public void init() {
        doctorDAO = new DoctorDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "add":
                    addDoctor(request, response);
                    break;
                case "update":
                    updateDoctor(request, response);
                    break;
                case "delete":
                    deleteDoctor(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/manage-doctors.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/admin/manage-doctors.jsp").forward(request, response);
        }
    }

    private void addDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        
        // Create user account first
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        
        User user = new User(username, password, email, "doctor");
        
        if (userDAO.registerUser(user)) {
            int userId = userDAO.getLastInsertedUserId(username);
            
            // Create doctor profile
            String name = request.getParameter("name");
            String specialization = request.getParameter("specialization");
            String phone = request.getParameter("phone");
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            String qualification = request.getParameter("qualification");
            int experience = Integer.parseInt(request.getParameter("experience"));
            
            Doctor doctor = new Doctor(userId, name, specialization, phone, departmentId, qualification, experience);
            
            if (doctorDAO.addDoctor(doctor)) {
                request.getSession().setAttribute("success", "Doctor added successfully");
            } else {
                request.getSession().setAttribute("error", "Failed to add doctor");
            }
        } else {
            request.getSession().setAttribute("error", "Failed to create user account");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-doctors.jsp");
    }

    private void updateDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String specialization = request.getParameter("specialization");
        String phone = request.getParameter("phone");
        int departmentId = Integer.parseInt(request.getParameter("departmentId"));
        String qualification = request.getParameter("qualification");
        int experience = Integer.parseInt(request.getParameter("experience"));
        
        Doctor doctor = doctorDAO.getDoctorById(id);
        doctor.setName(name);
        doctor.setSpecialization(specialization);
        doctor.setPhone(phone);
        doctor.setDepartmentId(departmentId);
        doctor.setQualification(qualification);
        doctor.setExperience(experience);
        
        if (doctorDAO.updateDoctor(doctor)) {
            request.getSession().setAttribute("success", "Doctor updated successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to update doctor");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-doctors.jsp");
    }

    private void deleteDoctor(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (doctorDAO.deleteDoctor(id)) {
            request.getSession().setAttribute("success", "Doctor deleted successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to delete doctor");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-doctors.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/manage-doctors.jsp");
    }
}
