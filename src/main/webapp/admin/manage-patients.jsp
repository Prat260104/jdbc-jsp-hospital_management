<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } List<Patient>
                        patients = null;
                        try {
                        PatientDAO patientDAO = new PatientDAO();
                        patients = patientDAO.getAllPatients();
                        } catch (SQLException e) {
                        e.printStackTrace();
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Manage Patients - Hospital Management System</title>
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
                                                class="sidebar-nav-link active">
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
                                    <h1 class="page-title">Manage Patients</h1>
                                    <p class="page-subtitle">View and manage patient records</p>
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

                                                        <!-- Patients Table -->
                                                        <div class="card">
                                                            <div class="table-container">
                                                                <table>
                                                                    <thead>
                                                                        <tr>
                                                                            <th>ID</th>
                                                                            <th>Name</th>
                                                                            <th>Age</th>
                                                                            <th>Gender</th>
                                                                            <th>Phone</th>
                                                                            <th>Blood Group</th>
                                                                            <th>Actions</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% if (patients !=null && !patients.isEmpty()) {
                                                                            for (Patient patient : patients) { %>
                                                                            <tr>
                                                                                <td>#<%= patient.getId() %>
                                                                                </td>
                                                                                <td><strong>
                                                                                        <%= patient.getName() %>
                                                                                    </strong></td>
                                                                                <td>
                                                                                    <%= patient.getAge() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= patient.getGender() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= patient.getPhone() %>
                                                                                </td>
                                                                                <td><span class="badge badge-info">
                                                                                        <%= patient.getBloodGroup()
                                                                                            !=null ?
                                                                                            patient.getBloodGroup()
                                                                                            : "N/A" %>
                                                                                    </span></td>
                                                                                <td>
                                                                                    <div class="table-actions">
                                                                                        <button
                                                                                            class="action-btn action-btn-edit"
                                                                                            data-name="<%= patient.getName() %>"
                                                                                            data-age="<%= patient.getAge() %>"
                                                                                            data-gender="<%= patient.getGender() %>"
                                                                                            data-phone="<%= patient.getPhone() %>"
                                                                                            data-address="<%= patient.getAddress() %>"
                                                                                            data-blood-group="<%= patient.getBloodGroup() %>"
                                                                                            data-medical-history="<%= patient.getMedicalHistory() %>"
                                                                                            onclick="viewPatient(this)">
                                                                                            👁️ View
                                                                                        </button>
                                                                                        <form
                                                                                            action="<%=request.getContextPath()%>/patient"
                                                                                            method="post"
                                                                                            style="display: inline;"
                                                                                            onsubmit="return confirm('Are you sure you want to delete this patient?');">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="delete">
                                                                                            <input type="hidden"
                                                                                                name="id"
                                                                                                value="<%= patient.getId() %>">
                                                                                            <button type="submit"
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
                                                                                        No patients found</td>
                                                                                </tr>
                                                                                <% } %>
                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                        </div>
                            </main>

                            <!-- View Patient Modal -->
                            <div id="viewModal" class="modal">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h3 class="modal-title">Patient Details</h3>
                                        <button class="modal-close" onclick="closeViewModal()">&times;</button>
                                    </div>
                                    <div>
                                        <p><strong>Name:</strong> <span id="viewName"></span></p>
                                        <p><strong>Age:</strong> <span id="viewAge"></span></p>
                                        <p><strong>Gender:</strong> <span id="viewGender"></span></p>
                                        <p><strong>Phone:</strong> <span id="viewPhone"></span></p>
                                        <p><strong>Address:</strong> <span id="viewAddress"></span></p>
                                        <p><strong>Blood Group:</strong> <span id="viewBloodGroup"></span></p>
                                        <p><strong>Medical History:</strong> <span id="viewMedicalHistory"></span></p>
                                        <button class="btn btn-secondary mt-3" onclick="closeViewModal()">Close</button>
                                    </div>
                                </div>
                            </div>

                            <script>
                                function viewPatient(btn) {
                                    const dataset = btn.dataset;
                                    document.getElementById('viewName').textContent = dataset.name;
                                    document.getElementById('viewAge').textContent = dataset.age;
                                    document.getElementById('viewGender').textContent = dataset.gender;
                                    document.getElementById('viewPhone').textContent = dataset.phone;
                                    document.getElementById('viewAddress').textContent = dataset.address || 'N/A';
                                    document.getElementById('viewBloodGroup').textContent = dataset.bloodGroup || 'N/A';
                                    document.getElementById('viewMedicalHistory').textContent = dataset.medicalHistory || 'None';
                                    document.getElementById('viewModal').classList.add('active');
                                }

                                function closeViewModal() {
                                    document.getElementById('viewModal').classList.remove('active');
                                }

                                window.onclick = function (event) {
                                    if (event.target.classList.contains('modal')) {
                                        event.target.classList.remove('active');
                                    }
                                }
                            </script>
                        </body>

                        </html>