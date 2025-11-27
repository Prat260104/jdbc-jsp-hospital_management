package com.hospital.servlet;

import com.hospital.dao.PatientDAO;
import com.hospital.dao.UserDAO;
import com.hospital.model.Patient;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class PatientServlet extends HttpServlet {
    private PatientDAO patientDAO;
    private UserDAO userDAO;

    @Override
    public void init() {
        patientDAO = new PatientDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "register":
                    registerPatient(request, response);
                    break;
                case "add":
                    addPatient(request, response);
                    break;
                case "update":
                    updatePatient(request, response);
                    break;
                case "delete":
                    deletePatient(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/manage-patients.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private void registerPatient(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        
        // Create user account
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        
        // Check if username already exists
        if (userDAO.usernameExists(username)) {
            request.setAttribute("error", "Username already exists");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        User user = new User(username, password, email, "patient");
        
        if (userDAO.registerUser(user)) {
            int userId = userDAO.getLastInsertedUserId(username);
            
            // Create patient profile
            String name = request.getParameter("name");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String bloodGroup = request.getParameter("bloodGroup");
            String medicalHistory = request.getParameter("medicalHistory");
            
            Patient patient = new Patient(userId, name, age, gender, phone, address, bloodGroup, medicalHistory);
            
            if (patientDAO.addPatient(patient)) {
                // Auto-login after registration
                User registeredUser = userDAO.getUserById(userId);
                request.getSession().setAttribute("user", registeredUser);
                request.getSession().setAttribute("userId", userId);
                request.getSession().setAttribute("username", username);
                request.getSession().setAttribute("role", "patient");
                request.getSession().setAttribute("patient", patient);
                request.getSession().setAttribute("patientId", patient.getId());
                
                response.sendRedirect(request.getContextPath() + "/patient/dashboard.jsp");
            } else {
                request.setAttribute("error", "Failed to create patient profile");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Failed to create user account");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private void addPatient(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        // Create user account first
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        
        User user = new User(username, password, email, "patient");
        
        if (userDAO.registerUser(user)) {
            int userId = userDAO.getLastInsertedUserId(username);
            
            // Create patient profile
            String name = request.getParameter("name");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String bloodGroup = request.getParameter("bloodGroup");
            String medicalHistory = request.getParameter("medicalHistory");
            
            Patient patient = new Patient(userId, name, age, gender, phone, address, bloodGroup, medicalHistory);
            
            if (patientDAO.addPatient(patient)) {
                request.getSession().setAttribute("success", "Patient added successfully");
            } else {
                request.getSession().setAttribute("error", "Failed to add patient");
            }
        } else {
            request.getSession().setAttribute("error", "Failed to create user account");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-patients.jsp");
    }

    private void updatePatient(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String bloodGroup = request.getParameter("bloodGroup");
        String medicalHistory = request.getParameter("medicalHistory");
        
        Patient patient = patientDAO.getPatientById(id);
        patient.setName(name);
        patient.setAge(age);
        patient.setGender(gender);
        patient.setPhone(phone);
        patient.setAddress(address);
        patient.setBloodGroup(bloodGroup);
        patient.setMedicalHistory(medicalHistory);
        
        if (patientDAO.updatePatient(patient)) {
            request.getSession().setAttribute("success", "Patient updated successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to update patient");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-patients.jsp");
    }

    private void deletePatient(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (patientDAO.deletePatient(id)) {
            request.getSession().setAttribute("success", "Patient deleted successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to delete patient");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-patients.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/manage-patients.jsp");
    }
}
