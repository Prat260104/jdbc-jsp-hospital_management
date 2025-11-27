<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% // Check if user is logged in and is doctor if (session.getAttribute("user")==null ||
                        !"doctor".equals(session.getAttribute("role"))) { response.sendRedirect(request.getContextPath()
                        + "/index.jsp" ); return; } Doctor doctor=(Doctor) session.getAttribute("doctor"); int
                        doctorId=(Integer) session.getAttribute("doctorId"); List<Appointment> todayAppointments = null;
                        List<Appointment> allAppointments = null;

                            try {
                            AppointmentDAO appointmentDAO = new AppointmentDAO();
                            todayAppointments = appointmentDAO.getTodayAppointmentsByDoctor(doctorId);
                            allAppointments = appointmentDAO.getAppointmentsByDoctor(doctorId);
                            } catch (SQLException e) {
                            e.printStackTrace();
                            }
                            %>
                            <!DOCTYPE html>
                            <html lang="en">

                            <head>
                                <meta charset="UTF-8">
                                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                <title>Doctor Dashboard - Hospital Management System</title>
                                <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
                                <style>
                                    .navbar {
                                        background: linear-gradient(135deg, hsl(280, 70%, 60%), hsl(210, 85%, 55%));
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
                                            <li><a href="<%=request.getContextPath()%>/doctor/dashboard.jsp"
                                                    class="navbar-link">Dashboard</a></li>
                                            <li><a href="<%=request.getContextPath()%>/doctor/appointments.jsp"
                                                    class="navbar-link">All Appointments</a></li>
                                            <li><a href="<%=request.getContextPath()%>/logout"
                                                    class="navbar-link">Logout</a></li>
                                        </ul>
                                    </div>
                                </nav>

                                <!-- Main Content -->
                                <div class="content">
                                    <div class="page-header">
                                        <h1 class="page-title">Welcome, Dr. <%= doctor.getName() %>!</h1>
                                        <p class="page-subtitle">
                                            <%= doctor.getSpecialization() %> | <%= doctor.getDepartmentName() %>
                                        </p>
                                    </div>

                                    <% if (session.getAttribute("success") !=null) { %>
                                        <div class="alert alert-success">
                                            <%= session.getAttribute("success") %>
                                        </div>
                                        <% session.removeAttribute("success"); %>
                                            <% } %>

                                                <!-- Today's Appointments -->
                                                <div class="card mb-4">
                                                    <div class="card-header">
                                                        <h3 class="card-title">Today's Appointments</h3>
                                                    </div>
                                                    <div class="table-container">
                                                        <table>
                                                            <thead>
                                                                <tr>
                                                                    <th>Time</th>
                                                                    <th>Patient</th>
                                                                    <th>Status</th>
                                                                    <th>Notes</th>
                                                                    <th>Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% if (todayAppointments !=null &&
                                                                    !todayAppointments.isEmpty()) { for (Appointment apt
                                                                    : todayAppointments) { String
                                                                    statusClass="Scheduled" .equals(apt.getStatus())
                                                                    ? "badge-info" : "badge-success" ; %>
                                                                    <tr>
                                                                        <td><strong>
                                                                                <%= apt.getAppointmentTime() %>
                                                                            </strong></td>
                                                                        <td>
                                                                            <%= apt.getPatientName() %>
                                                                        </td>
                                                                        <td><span class="badge <%= statusClass %>">
                                                                                <%= apt.getStatus() %>
                                                                            </span></td>
                                                                        <td>
                                                                            <%= apt.getNotes() !=null ? apt.getNotes()
                                                                                : "N/A" %>
                                                                        </td>
                                                                        <td>
                                                                            <% if ("Scheduled".equals(apt.getStatus()))
                                                                                { %>
                                                                                <form
                                                                                    action="<%=request.getContextPath()%>/appointment"
                                                                                    method="post"
                                                                                    style="display: inline;">
                                                                                    <input type="hidden" name="action"
                                                                                        value="updateStatus">
                                                                                    <input type="hidden" name="id"
                                                                                        value="<%= apt.getId() %>">
                                                                                    <input type="hidden" name="status"
                                                                                        value="Completed">
                                                                                    <input type="hidden"
                                                                                        name="redirectUrl"
                                                                                        value="/doctor/dashboard.jsp">
                                                                                    <button type="submit"
                                                                                        class="btn btn-sm btn-success">Mark
                                                                                        Complete</button>
                                                                                </form>
                                                                                <% } %>
                                                                        </td>
                                                                    </tr>
                                                                    <% } } else { %>
                                                                        <tr>
                                                                            <td colspan="5" class="text-center">No
                                                                                appointments for today</td>
                                                                        </tr>
                                                                        <% } %>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>

                                                <!-- All Appointments -->
                                                <div class="card">
                                                    <div class="card-header">
                                                        <h3 class="card-title">All Appointments</h3>
                                                    </div>
                                                    <div class="table-container">
                                                        <table>
                                                            <thead>
                                                                <tr>
                                                                    <th>Date</th>
                                                                    <th>Time</th>
                                                                    <th>Patient</th>
                                                                    <th>Status</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% if (allAppointments !=null &&
                                                                    !allAppointments.isEmpty()) { int count=0; for
                                                                    (Appointment apt : allAppointments) { if (count>=
                                                                    10) break;
                                                                    String statusClass =
                                                                    "Scheduled".equals(apt.getStatus()) ? "badge-info" :
                                                                    "Completed".equals(apt.getStatus()) ?
                                                                    "badge-success" : "badge-danger";
                                                                    %>
                                                                    <tr>
                                                                        <td>
                                                                            <%= apt.getAppointmentDate() %>
                                                                        </td>
                                                                        <td>
                                                                            <%= apt.getAppointmentTime() %>
                                                                        </td>
                                                                        <td><strong>
                                                                                <%= apt.getPatientName() %>
                                                                            </strong></td>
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
                                </div>
                            </body>

                            </html>