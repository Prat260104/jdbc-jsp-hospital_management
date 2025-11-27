package com.hospital.servlet;

import com.hospital.dao.AppointmentDAO;
import com.hospital.model.Appointment;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.sql.Time;

public class AppointmentServlet extends HttpServlet {
    private AppointmentDAO appointmentDAO;

    @Override
    public void init() {
        appointmentDAO = new AppointmentDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "book":
                    bookAppointment(request, response);
                    break;
                case "update":
                    updateAppointment(request, response);
                    break;
                case "updateStatus":
                    updateStatus(request, response);
                    break;
                case "cancel":
                    cancelAppointment(request, response);
                    break;
                case "delete":
                    deleteAppointment(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/patient/appointments.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/patient/book-appointment.jsp").forward(request, response);
        }
    }

    private void bookAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        Date appointmentDate = Date.valueOf(request.getParameter("appointmentDate"));
        Time appointmentTime = Time.valueOf(request.getParameter("appointmentTime") + ":00");
        String notes = request.getParameter("notes");
        
        Appointment appointment = new Appointment(patientId, doctorId, appointmentDate, 
                                                  appointmentTime, "Scheduled", notes);
        
        if (appointmentDAO.bookAppointment(appointment)) {
            request.getSession().setAttribute("success", "Appointment booked successfully");
            response.sendRedirect(request.getContextPath() + "/patient/appointments.jsp");
        } else {
            request.getSession().setAttribute("error", "Failed to book appointment");
            response.sendRedirect(request.getContextPath() + "/patient/book-appointment.jsp");
        }
    }

    private void updateAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        Date appointmentDate = Date.valueOf(request.getParameter("appointmentDate"));
        Time appointmentTime = Time.valueOf(request.getParameter("appointmentTime") + ":00");
        String status = request.getParameter("status");
        String notes = request.getParameter("notes");
        
        Appointment appointment = new Appointment(id, patientId, doctorId, appointmentDate, 
                                                  appointmentTime, status, notes);
        
        if (appointmentDAO.updateAppointment(appointment)) {
            request.getSession().setAttribute("success", "Appointment updated successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to update appointment");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-appointments.jsp");
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");
        String redirectUrl = request.getParameter("redirectUrl");
        
        if (appointmentDAO.updateAppointmentStatus(id, status)) {
            request.getSession().setAttribute("success", "Appointment status updated successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to update appointment status");
        }
        
        response.sendRedirect(request.getContextPath() + redirectUrl);
    }

    private void cancelAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (appointmentDAO.cancelAppointment(id)) {
            request.getSession().setAttribute("success", "Appointment cancelled successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to cancel appointment");
        }
        
        response.sendRedirect(request.getContextPath() + "/patient/appointments.jsp");
    }

    private void deleteAppointment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (appointmentDAO.deleteAppointment(id)) {
            request.getSession().setAttribute("success", "Appointment deleted successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to delete appointment");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-appointments.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/patient/appointments.jsp");
    }
}
