<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% // Check if user is logged in and is patient if (session.getAttribute("user")==null ||
                        !"patient".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } Patient
                        patient=(Patient) session.getAttribute("patient"); int patientId=(Integer)
                        session.getAttribute("patientId"); List<Appointment> appointments = null;
                        int upcomingCount = 0;

                        try {
                        AppointmentDAO appointmentDAO = new AppointmentDAO();
                        appointments = appointmentDAO.getAppointmentsByPatient(patientId);
                        upcomingCount = appointmentDAO.getUpcomingAppointmentsCount(patientId);
                        } catch (SQLException e) {
                        e.printStackTrace();
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Patient Dashboard - Hospital Management System</title>
                            <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
                            <style>
                                .navbar {
                                    background: linear-gradient(135deg, hsl(210, 85%, 55%), hsl(160, 70%, 50%));
                                    padding: var(--spacing-md) var(--spacing-lg);
                                    color: white;
                                    box-shadow: var(--shadow-md);
                                }

                                .navbar-content {
                                    max-width: 1200px;
                                    margin: 0 auto;
                                    display: flex;
                                    justify-content: space-between;
                                    align-items: center;
                                }

                                .navbar-logo {
                                    font-size: 1.5rem;
                                    font-weight: 700;
                                }

                                .navbar-menu {
                                    display: flex;
                                    gap: var(--spacing-md);
                                    list-style: none;
                                }

                                .navbar-link {
                                    color: white;
                                    padding: 0.5rem 1rem;
                                    border-radius: var(--radius-sm);
                                    transition: background var(--transition-fast);
                                }

                                .navbar-link:hover {
                                    background: rgba(255, 255, 255, 0.2);
                                }

                                .content {
                                    max-width: 1200px;
                                    margin: var(--spacing-xl) auto;
                                    padding: 0 var(--spacing-md);
                                }
                            </style>
                        </head>

                        <body>
                            <!-- Navbar -->
                            <nav class="navbar">
                                <div class="navbar-content">
                                    <div class="navbar-logo">🏥 HMS</div>
                                    <ul class="navbar-menu">
                                        <li><a href="<%=request.getContextPath()%>/patient/dashboard.jsp"
                                                class="navbar-link">Dashboard</a></li>
                                        <li><a href="<%=request.getContextPath()%>/patient/book-appointment.jsp"
                                                class="navbar-link">Book Appointment</a></li>
                                        <li><a href="<%=request.getContextPath()%>/patient/appointments.jsp"
                                                class="navbar-link">My Appointments</a></li>
                                        <li><a href="<%=request.getContextPath()%>/logout"
                                                class="navbar-link">Logout</a></li>
                                    </ul>
                                </div>
                            </nav>

                            <!-- Main Content -->
                            <div class="content">
                                <div class="page-header">
                                    <h1 class="page-title">Welcome, <%= patient.getName() %>!</h1>
                                    <p class="page-subtitle">Manage your appointments and health records</p>
                                </div>

                                <% if (session.getAttribute("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= session.getAttribute("success") %>
                                    </div>
                                    <% session.removeAttribute("success"); %>
                                        <% } %>

                                            <!-- Stats -->
                                            <div class="row mb-4">
                                                <div class="col-6">
                                                    <div class="card">
                                                        <h3>📅 Upcoming Appointments</h3>
                                                        <div class="stat-card-value">
                                                            <%= upcomingCount %>
                                                        </div>
                                                        <a href="<%=request.getContextPath()%>/patient/appointments.jsp"
                                                            class="btn btn-primary mt-3">View All</a>
                                                    </div>
                                                </div>
                                                <div class="col-6">
                                                    <div class="card">
                                                        <h3>➕ Book New Appointment</h3>
                                                        <p class="text-muted">Schedule a visit with our doctors</p>
                                                        <a href="<%=request.getContextPath()%>/patient/book-appointment.jsp"
                                                            class="btn btn-success mt-3">Book Now</a>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Recent Appointments -->
                                            <div class="card">
                                                <div class="card-header">
                                                    <h3 class="card-title">Recent Appointments</h3>
                                                </div>
                                                <div class="table-container">
                                                    <table>
                                                        <thead>
                                                            <tr>
                                                                <th>Doctor</th>
                                                                <th>Date</th>
                                                                <th>Time</th>
                                                                <th>Status</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% if (appointments !=null && !appointments.isEmpty()) { int
                                                                count=0; for (Appointment apt : appointments) { if
                                                                (count>= 5) break;
                                                                String statusClass = "Scheduled".equals(apt.getStatus())
                                                                ? "badge-info" :
                                                                "Completed".equals(apt.getStatus()) ? "badge-success" :
                                                                "badge-danger";
                                                                %>
                                                                <tr>
                                                                    <td><strong>
                                                                            <%= apt.getDoctorName() %>
                                                                        </strong></td>
                                                                    <td>
                                                                        <%= apt.getAppointmentDate() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= apt.getAppointmentTime() %>
                                                                    </td>
                                                                    <td><span class="badge <%= statusClass %>">
                                                                            <%= apt.getStatus() %>
                                                                        </span></td>
                                                                </tr>
                                                                <% count++; } } else { %>
                                                                    <tr>
                                                                        <td colspan="4" class="text-center">No
                                                                            appointments found</td>
                                                                    </tr>
                                                                    <% } %>
                                                        </tbody>
                                                    </table>
                                                </div>
                                            </div>

                                            <!-- Patient Info -->
                                            <div class="card mt-4">
                                                <div class="card-header">
                                                    <h3 class="card-title">Your Information</h3>
                                                </div>
                                                <div class="row">
                                                    <div class="col-6">
                                                        <p><strong>Age:</strong>
                                                            <%= patient.getAge() %> years
                                                        </p>
                                                        <p><strong>Gender:</strong>
                                                            <%= patient.getGender() %>
                                                        </p>
                                                        <p><strong>Blood Group:</strong>
                                                            <%= patient.getBloodGroup() !=null ? patient.getBloodGroup()
                                                                : "N/A" %>
                                                        </p>
                                                    </div>
                                                    <div class="col-6">
                                                        <p><strong>Phone:</strong>
                                                            <%= patient.getPhone() %>
                                                        </p>
                                                        <p><strong>Address:</strong>
                                                            <%= patient.getAddress() %>
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>
                            </div>
                        </body>

                        </html>