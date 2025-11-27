<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="java.sql.SQLException" %>
            <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("role"))) {
                response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } int doctorCount=0; int
                patientCount=0; int appointmentCount=0; int departmentCount=0; try { DoctorDAO doctorDAO=new
                DoctorDAO(); PatientDAO patientDAO=new PatientDAO(); AppointmentDAO appointmentDAO=new AppointmentDAO();
                DepartmentDAO departmentDAO=new DepartmentDAO(); doctorCount=doctorDAO.getDoctorCount();
                patientCount=patientDAO.getPatientCount(); appointmentCount=appointmentDAO.getAppointmentCount();
                departmentCount=departmentDAO.getDepartmentCount(); } catch (SQLException e) { e.printStackTrace(); } %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Admin Dashboard - Hospital Management System</title>
                    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
                    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
                </head>

                <body>
                    <!-- Sidebar -->
                    <aside class="sidebar">
                        <div class="sidebar-header">
                            <div class="sidebar-logo">🏥 HMS</div>
                            <p class="text-muted" style="font-size: 0.875rem;">Admin Panel</p>
                        </div>

                        <nav>
                            <ul class="sidebar-nav">
                                <li class="sidebar-nav-item">
                                    <a href="<%=request.getContextPath()%>/admin/dashboard.jsp"
                                        class="sidebar-nav-link active">
                                        📊 Dashboard
                                    </a>
                                </li>
                                <li class="sidebar-nav-item">
                                    <a href="<%=request.getContextPath()%>/admin/manage-doctors.jsp"
                                        class="sidebar-nav-link">
                                        👨‍⚕️ Manage Doctors
                                    </a>
                                </li>
                                <li class="sidebar-nav-item">
                                    <a href="<%=request.getContextPath()%>/admin/manage-patients.jsp"
                                        class="sidebar-nav-link">
                                        🏥 Manage Patients
                                    </a>
                                </li>
                                <li class="sidebar-nav-item">
                                    <a href="<%=request.getContextPath()%>/admin/manage-appointments.jsp"
                                        class="sidebar-nav-link">
                                        📅 Manage Appointments
                                    </a>
                                </li>
                                <li class="sidebar-nav-item">
                                    <a href="<%=request.getContextPath()%>/admin/manage-departments.jsp"
                                        class="sidebar-nav-link">
                                        🏢 Manage Departments
                                    </a>
                                </li>
                                <li class="sidebar-nav-item" style="margin-top: auto; padding-top: var(--spacing-lg);">
                                    <a href="<%=request.getContextPath()%>/logout" class="sidebar-nav-link">
                                        🚪 Logout
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </aside>

                    <!-- Main Content -->
                    <main class="main-content">
                        <div class="page-header">
                            <h1 class="page-title">Dashboard</h1>
                            <p class="page-subtitle">Welcome back, <%= session.getAttribute("username") %>!</p>
                        </div>

                        <% if (session.getAttribute("success") !=null) { %>
                            <div class="alert alert-success">
                                <%= session.getAttribute("success") %>
                            </div>
                            <% session.removeAttribute("success"); %>
                                <% } %>

                                    <% if (session.getAttribute("error") !=null) { %>
                                        <div class="alert alert-error">
                                            <%= session.getAttribute("error") %>
                                        </div>
                                        <% session.removeAttribute("error"); %>
                                            <% } %>

                                                <!-- Statistics Cards -->
                                                <div class="stats-grid">
                                                    <div class="stat-card fade-in">
                                                        <div class="stat-card-icon primary">👨‍⚕️</div>
                                                        <div class="stat-card-label">Total Doctors</div>
                                                        <div class="stat-card-value">
                                                            <%= doctorCount %>
                                                        </div>
                                                    </div>

                                                    <div class="stat-card fade-in" style="animation-delay: 0.1s;">
                                                        <div class="stat-card-icon success">🏥</div>
                                                        <div class="stat-card-label">Total Patients</div>
                                                        <div class="stat-card-value">
                                                            <%= patientCount %>
                                                        </div>
                                                    </div>

                                                    <div class="stat-card fade-in" style="animation-delay: 0.2s;">
                                                        <div class="stat-card-icon warning">📅</div>
                                                        <div class="stat-card-label">Total Appointments</div>
                                                        <div class="stat-card-value">
                                                            <%= appointmentCount %>
                                                        </div>
                                                    </div>

                                                    <div class="stat-card fade-in" style="animation-delay: 0.3s;">
                                                        <div class="stat-card-icon info">🏢</div>
                                                        <div class="stat-card-label">Departments</div>
                                                        <div class="stat-card-value">
                                                            <%= departmentCount %>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Quick Actions -->
                                                <div class="card">
                                                    <div class="card-header">
                                                        <h3 class="card-title">Quick Actions</h3>
                                                    </div>
                                                    <div class="card-body">
                                                        <div class="row">
                                                            <div class="col-3">
                                                                <a href="<%=request.getContextPath()%>/admin/manage-doctors.jsp"
                                                                    class="btn btn-primary" style="width: 100%;">
                                                                    Add Doctor
                                                                </a>
                                                            </div>
                                                            <div class="col-3">
                                                                <a href="<%=request.getContextPath()%>/admin/manage-patients.jsp"
                                                                    class="btn btn-success" style="width: 100%;">
                                                                    Add Patient
                                                                </a>
                                                            </div>
                                                            <div class="col-3">
                                                                <a href="<%=request.getContextPath()%>/admin/manage-appointments.jsp"
                                                                    class="btn btn-primary" style="width: 100%;">
                                                                    View Appointments
                                                                </a>
                                                            </div>
                                                            <div class="col-3">
                                                                <a href="<%=request.getContextPath()%>/admin/manage-departments.jsp"
                                                                    class="btn btn-secondary" style="width: 100%;">
                                                                    Manage Departments
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- System Info -->
                                                <div class="card mt-4">
                                                    <div class="card-header">
                                                        <h3 class="card-title">System Information</h3>
                                                    </div>
                                                    <div class="card-body">
                                                        <p><strong>Hospital Management System</strong></p>
                                                        <p class="text-muted">Version 1.0 - Built with JSP, Servlets,
                                                            and JDBC</p>
                                                        <p class="text-muted">Logged in as: <strong>
                                                                <%= session.getAttribute("username") %>
                                                            </strong> (Admin)</p>
                                                    </div>
                                                </div>
                    </main>
                </body>

                </html>