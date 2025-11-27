<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } List<Appointment>
                        appointments = null;
                        try {
                        AppointmentDAO appointmentDAO = new AppointmentDAO();
                        appointments = appointmentDAO.getAllAppointments();
                        } catch (SQLException e) {
                        e.printStackTrace();
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Manage Appointments - Hospital Management System</title>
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
                                                class="sidebar-nav-link">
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
                                                class="sidebar-nav-link active">
                                                📅 Manage Appointments
                                            </a>
                                        </li>
                                        <li class="sidebar-nav-item">
                                            <a href="<%=request.getContextPath()%>/admin/manage-departments.jsp"
                                                class="sidebar-nav-link">
                                                🏢 Manage Departments
                                            </a>
                                        </li>
                                        <li class="sidebar-nav-item"
                                            style="margin-top: auto; padding-top: var(--spacing-lg);">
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
                                    <h1 class="page-title">Manage Appointments</h1>
                                    <p class="page-subtitle">View and manage all appointments</p>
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

                                                        <!-- Appointments Table -->
                                                        <div class="card">
                                                            <div class="table-container">
                                                                <table>
                                                                    <thead>
                                                                        <tr>
                                                                            <th>ID</th>
                                                                            <th>Patient</th>
                                                                            <th>Doctor</th>
                                                                            <th>Date</th>
                                                                            <th>Time</th>
                                                                            <th>Status</th>
                                                                            <th>Actions</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% if (appointments !=null &&
                                                                            !appointments.isEmpty()) { for (Appointment
                                                                            appointment : appointments) { String
                                                                            statusClass="" ; if
                                                                            ("Scheduled".equals(appointment.getStatus()))
                                                                            { statusClass="badge-info" ; } else if
                                                                            ("Completed".equals(appointment.getStatus()))
                                                                            { statusClass="badge-success" ; } else if
                                                                            ("Cancelled".equals(appointment.getStatus()))
                                                                            { statusClass="badge-danger" ; } %>
                                                                            <tr>
                                                                                <td>#<%= appointment.getId() %>
                                                                                </td>
                                                                                <td><strong>
                                                                                        <%= appointment.getPatientName()
                                                                                            %>
                                                                                    </strong></td>
                                                                                <td>
                                                                                    <%= appointment.getDoctorName() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= appointment.getAppointmentDate()
                                                                                        %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= appointment.getAppointmentTime()
                                                                                        %>
                                                                                </td>
                                                                                <td><span
                                                                                        class="badge <%= statusClass %>">
                                                                                        <%= appointment.getStatus() %>
                                                                                    </span></td>
                                                                                <td>
                                                                                    <div class="table-actions">
                                                                                        <% if
                                                                                            ("Scheduled".equals(appointment.getStatus()))
                                                                                            { %>
                                                                                            <form
                                                                                                action="<%=request.getContextPath()%>/appointment"
                                                                                                method="post"
                                                                                                style="display: inline;">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="updateStatus">
                                                                                                <input type="hidden"
                                                                                                    name="id"
                                                                                                    value="<%= appointment.getId() %>">
                                                                                                <input type="hidden"
                                                                                                    name="status"
                                                                                                    value="Completed">
                                                                                                <input type="hidden"
                                                                                                    name="redirectUrl"
                                                                                                    value="/admin/manage-appointments.jsp">
                                                                                                <button type="submit"
                                                                                                    class="action-btn action-btn-edit">
                                                                                                    ✅ Complete
                                                                                                </button>
                                                                                            </form>
                                                                                            <% } %>
                                                                                                <form
                                                                                                    action="<%=request.getContextPath()%>/appointment"
                                                                                                    method="post"
                                                                                                    style="display: inline;"
                                                                                                    onsubmit="return confirm('Are you sure you want to delete this appointment?');">
                                                                                                    <input type="hidden"
                                                                                                        name="action"
                                                                                                        value="delete">
                                                                                                    <input type="hidden"
                                                                                                        name="id"
                                                                                                        value="<%= appointment.getId() %>">
                                                                                                    <button
                                                                                                        type="submit"
                                                                                                        class="action-btn action-btn-delete">
                                                                                                        🗑️ Delete
                                                                                                    </button>
                                                                                                </form>
                                                                                    </div>
                                                                                </td>
                                                                            </tr>
                                                                            <% } } else { %>
                                                                                <tr>
                                                                                    <td colspan="7" class="text-center">
                                                                                        No appointments found</td>
                                                                                </tr>
                                                                                <% } %>
                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                        </div>
                            </main>
                        </body>

                        </html>