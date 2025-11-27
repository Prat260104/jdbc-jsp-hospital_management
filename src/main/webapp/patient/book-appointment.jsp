<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% // Check if user is logged in and is patient if (session.getAttribute("user")==null ||
                        !"patient".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } int
                        patientId=(Integer) session.getAttribute("patientId"); List<Doctor> doctors = null;

                        try {
                        DoctorDAO doctorDAO = new DoctorDAO();
                        doctors = doctorDAO.getAllDoctors();
                        } catch (SQLException e) {
                        e.printStackTrace();
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Book Appointment - Hospital Management System</title>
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
                                    max-width: 800px;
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
                                    <h1 class="page-title">Book Appointment</h1>
                                    <p class="page-subtitle">Schedule a visit with our doctors</p>
                                </div>

                                <% if (session.getAttribute("error") !=null) { %>
                                    <div class="alert alert-error">
                                        <%= session.getAttribute("error") %>
                                    </div>
                                    <% session.removeAttribute("error"); %>
                                        <% } %>

                                            <div class="card">
                                                <form action="<%=request.getContextPath()%>/appointment" method="post">
                                                    <input type="hidden" name="action" value="book">
                                                    <input type="hidden" name="patientId" value="<%= patientId %>">

                                                    <div class="form-group">
                                                        <label class="form-label">Select Doctor *</label>
                                                        <select class="form-control" name="doctorId" required>
                                                            <option value="">Choose a doctor</option>
                                                            <% if (doctors !=null) { for (Doctor doctor : doctors) { %>
                                                                <option value="<%= doctor.getId() %>">
                                                                    <%= doctor.getName() %> - <%=
                                                                            doctor.getSpecialization() %>
                                                                </option>
                                                                <% } } %>
                                                        </select>
                                                    </div>

                                                    <div class="form-group">
                                                        <label class="form-label">Appointment Date *</label>
                                                        <input type="date" class="form-control" name="appointmentDate"
                                                            min="<%= java.time.LocalDate.now() %>" required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label class="form-label">Appointment Time *</label>
                                                        <input type="time" class="form-control" name="appointmentTime"
                                                            required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label class="form-label">Notes (Optional)</label>
                                                        <textarea class="form-control" name="notes" rows="4"
                                                            placeholder="Describe your symptoms or reason for visit"></textarea>
                                                    </div>

                                                    <div class="d-flex gap-2">
                                                        <button type="submit" class="btn btn-primary" style="flex: 1;">
                                                            Book Appointment
                                                        </button>
                                                        <a href="<%=request.getContextPath()%>/patient/dashboard.jsp"
                                                            class="btn btn-secondary" style="flex: 1;">
                                                            Cancel
                                                        </a>
                                                    </div>
                                                </form>
                                            </div>
                            </div>
                        </body>

                        </html>