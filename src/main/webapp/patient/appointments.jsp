<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% // Check if user is logged in and is patient if (session.getAttribute("user")==null ||
                        !"patient".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } int
                        patientId=(Integer) session.getAttribute("patientId"); List<Appointment> appointments = null;

                        try {
                        AppointmentDAO appointmentDAO = new AppointmentDAO();
                        appointments = appointmentDAO.getAppointmentsByPatient(patientId);
                        } catch (SQLException e) {
                        e.printStackTrace();
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>My Appointments - Hospital Management System</title>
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
                                    <h1 class="page-title">My Appointments</h1>
                                    <p class="page-subtitle">View and manage your appointments</p>
                                </div>

                                <% if (session.getAttribute("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= session.getAttribute("success") %>
                                    </div>
                                    <% session.removeAttribute("success"); %>
                                        <% } %>

                                            <div class="card">
                                                <div class="table-container">
                                                    <table>
                                                        <thead>
                                                            <tr>
                                                                <th>Doctor</th>
                                                                <th>Date</th>
                                                                <th>Time</th>
                                                                <th>Status</th>
                                                                <th>Notes</th>
                                                                <th>Actions</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% if (appointments !=null && !appointments.isEmpty()) { for
                                                                (Appointment apt : appointments) { String
                                                                statusClass="Scheduled" .equals(apt.getStatus())
                                                                ? "badge-info" : "Completed" .equals(apt.getStatus())
                                                                ? "badge-success" : "badge-danger" ; %>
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
                                                                    <td>
                                                                        <%= apt.getNotes() !=null ? apt.getNotes()
                                                                            : "N/A" %>
                                                                    </td>
                                                                    <td>
                                                                        <% if ("Scheduled".equals(apt.getStatus())) { %>
                                                                            <form
                                                                                action="<%=request.getContextPath()%>/appointment"
                                                                                method="post" style="display: inline;"
                                                                                onsubmit="return confirm('Are you sure you want to cancel this appointment?');">
                                                                                <input type="hidden" name="action"
                                                                                    value="cancel">
                                                                                <input type="hidden" name="id"
                                                                                    value="<%= apt.getId() %>">
                                                                                <button type="submit"
                                                                                    class="btn btn-sm btn-danger">Cancel</button>
                                                                            </form>
                                                                            <% } else { %>
                                                                                <span class="text-muted">-</span>
                                                                                <% } %>
                                                                    </td>
                                                                </tr>
                                                                <% } } else { %>
                                                                    <tr>
                                                                        <td colspan="6" class="text-center">No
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