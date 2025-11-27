<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } List<Doctor> doctors
                        = null;
                        List<Department> departments = null;

                            try {
                            DoctorDAO doctorDAO = new DoctorDAO();
                            DepartmentDAO departmentDAO = new DepartmentDAO();
                            doctors = doctorDAO.getAllDoctors();
                            departments = departmentDAO.getAllDepartments();
                            } catch (SQLException e) {
                            e.printStackTrace();
                            }
                            %>
                            <!DOCTYPE html>
                            <html lang="en">

                            <head>
                                <meta charset="UTF-8">
                                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                <title>Manage Doctors - Hospital Management System</title>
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
                                                    class="sidebar-nav-link active">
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
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <h1 class="page-title">Manage Doctors</h1>
                                                <p class="page-subtitle">Add, edit, or remove doctors from the system
                                                </p>
                                            </div>
                                            <button class="btn btn-primary" onclick="showAddModal()">
                                                ➕ Add New Doctor
                                            </button>
                                        </div>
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

                                                            <!-- Doctors Table -->
                                                            <div class="card">
                                                                <div class="table-container">
                                                                    <table>
                                                                        <thead>
                                                                            <tr>
                                                                                <th>ID</th>
                                                                                <th>Name</th>
                                                                                <th>Specialization</th>
                                                                                <th>Department</th>
                                                                                <th>Phone</th>
                                                                                <th>Experience</th>
                                                                                <th>Actions</th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody>
                                                                            <% if (doctors !=null && !doctors.isEmpty())
                                                                                { for (Doctor doctor : doctors) { %>
                                                                                <tr>
                                                                                    <td>#<%= doctor.getId() %>
                                                                                    </td>
                                                                                    <td><strong>
                                                                                            <%= doctor.getName() %>
                                                                                        </strong></td>
                                                                                    <td>
                                                                                        <%= doctor.getSpecialization()
                                                                                            %>
                                                                                    </td>
                                                                                    <td>
                                                                                        <%= doctor.getDepartmentName()
                                                                                            !=null ?
                                                                                            doctor.getDepartmentName()
                                                                                            : "N/A" %>
                                                                                    </td>
                                                                                    <td>
                                                                                        <%= doctor.getPhone() %>
                                                                                    </td>
                                                                                    <td>
                                                                                        <%= doctor.getExperience() %>
                                                                                            years
                                                                                    </td>
                                                                                    <td>
                                                                                        <div class="table-actions">
                                                                                            <button
                                                                                                class="action-btn action-btn-edit"
                                                                                                data-id="<%= doctor.getId() %>"
                                                                                                data-name="<%= doctor.getName() %>"
                                                                                                data-specialization="<%= doctor.getSpecialization() %>"
                                                                                                data-phone="<%= doctor.getPhone() %>"
                                                                                                data-department-id="<%= doctor.getDepartmentId() %>"
                                                                                                data-qualification="<%= doctor.getQualification() %>"
                                                                                                data-experience="<%= doctor.getExperience() %>"
                                                                                                onclick="editDoctor(this)">
                                                                                                ✏️ Edit
                                                                                            </button>
                                                                                            <form
                                                                                                action="<%=request.getContextPath()%>/doctor"
                                                                                                method="post"
                                                                                                style="display: inline;"
                                                                                                onsubmit="return confirm('Are you sure you want to delete this doctor?');">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="delete">
                                                                                                <input type="hidden"
                                                                                                    name="id"
                                                                                                    value="<%= doctor.getId() %>">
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
                                                                                        <td colspan="7"
                                                                                            class="text-center">No
                                                                                            doctors found</td>
                                                                                    </tr>
                                                                                    <% } %>
                                                                        </tbody>
                                                                    </table>
                                                                </div>
                                                            </div>
                                </main>

                                <!-- Add Doctor Modal -->
                                <div id="addModal" class="modal">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h3 class="modal-title">Add New Doctor</h3>
                                            <button class="modal-close" onclick="closeAddModal()">&times;</button>
                                        </div>
                                        <form action="<%=request.getContextPath()%>/doctor" method="post">
                                            <input type="hidden" name="action" value="add">

                                            <div class="form-group">
                                                <label class="form-label">Username *</label>
                                                <input type="text" class="form-control" name="username" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Password *</label>
                                                <input type="password" class="form-control" name="password" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Email *</label>
                                                <input type="email" class="form-control" name="email" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Full Name *</label>
                                                <input type="text" class="form-control" name="name" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Specialization *</label>
                                                <input type="text" class="form-control" name="specialization" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Phone *</label>
                                                <input type="tel" class="form-control" name="phone" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Department *</label>
                                                <select class="form-control" name="departmentId" required>
                                                    <option value="">Select Department</option>
                                                    <% if (departments !=null) { for (Department dept : departments) {
                                                        %>
                                                        <option value="<%= dept.getId() %>">
                                                            <%= dept.getName() %>
                                                        </option>
                                                        <% } } %>
                                                </select>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Qualification *</label>
                                                <input type="text" class="form-control" name="qualification" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Experience (years) *</label>
                                                <input type="number" class="form-control" name="experience" min="0"
                                                    required>
                                            </div>

                                            <div class="d-flex gap-2">
                                                <button type="submit" class="btn btn-primary" style="flex: 1;">Add
                                                    Doctor</button>
                                                <button type="button" class="btn btn-secondary"
                                                    onclick="closeAddModal()" style="flex: 1;">Cancel</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>

                                <!-- Edit Doctor Modal -->
                                <div id="editModal" class="modal">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h3 class="modal-title">Edit Doctor</h3>
                                            <button class="modal-close" onclick="closeEditModal()">&times;</button>
                                        </div>
                                        <form action="<%=request.getContextPath()%>/doctor" method="post">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" id="editId">

                                            <div class="form-group">
                                                <label class="form-label">Full Name *</label>
                                                <input type="text" class="form-control" name="name" id="editName"
                                                    required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Specialization *</label>
                                                <input type="text" class="form-control" name="specialization"
                                                    id="editSpecialization" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Phone *</label>
                                                <input type="tel" class="form-control" name="phone" id="editPhone"
                                                    required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Department *</label>
                                                <select class="form-control" name="departmentId" id="editDepartmentId"
                                                    required>
                                                    <% if (departments !=null) { for (Department dept : departments) {
                                                        %>
                                                        <option value="<%= dept.getId() %>">
                                                            <%= dept.getName() %>
                                                        </option>
                                                        <% } } %>
                                                </select>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Qualification *</label>
                                                <input type="text" class="form-control" name="qualification"
                                                    id="editQualification" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Experience (years) *</label>
                                                <input type="number" class="form-control" name="experience"
                                                    id="editExperience" min="0" required>
                                            </div>

                                            <div class="d-flex gap-2">
                                                <button type="submit" class="btn btn-success" style="flex: 1;">Update
                                                    Doctor</button>
                                                <button type="button" class="btn btn-secondary"
                                                    onclick="closeEditModal()" style="flex: 1;">Cancel</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>

                                <script>
                                    function showAddModal() {
                                        document.getElementById('addModal').classList.add('active');
                                    }

                                    function closeAddModal() {
                                        document.getElementById('addModal').classList.remove('active');
                                    }

                                    function editDoctor(button) {
                                        const dataset = button.dataset;
                                        document.getElementById('editId').value = dataset.id;
                                        document.getElementById('editName').value = dataset.name;
                                        document.getElementById('editSpecialization').value = dataset.specialization;
                                        document.getElementById('editPhone').value = dataset.phone;
                                        document.getElementById('editDepartmentId').value = dataset.departmentId;
                                        document.getElementById('editQualification').value = dataset.qualification;
                                        document.getElementById('editExperience').value = dataset.experience;
                                        document.getElementById('editModal').classList.add('active');
                                    }

                                    function closeEditModal() {
                                        document.getElementById('editModal').classList.remove('active');
                                    }

                                    // Close modals when clicking outside
                                    window.onclick = function (event) {
                                        if (event.target.classList.contains('modal')) {
                                            event.target.classList.remove('active');
                                        }
                                    }
                                </script>
                            </body>

                            </html>