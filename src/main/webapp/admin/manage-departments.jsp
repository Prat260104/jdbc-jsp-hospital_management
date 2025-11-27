<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*" %>
        <%@ page import="com.hospital.model.*" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.sql.SQLException" %>
                    <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("role"))) {
                        response.sendRedirect(request.getContextPath() + "/index.jsp" ); return; } List<Department>
                        departments = null;
                        try {
                        DepartmentDAO departmentDAO = new DepartmentDAO();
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
                            <title>Manage Departments - Hospital Management System</title>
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
                                                class="sidebar-nav-link">
                                                📅 Manage Appointments
                                            </a>
                                        </li>
                                        <li class="sidebar-nav-item">
                                            <a href="<%=request.getContextPath()%>/admin/manage-departments.jsp"
                                                class="sidebar-nav-link active">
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
                                            <h1 class="page-title">Manage Departments</h1>
                                            <p class="page-subtitle">Organize hospital departments</p>
                                        </div>
                                        <button class="btn btn-primary" onclick="showAddModal()">
                                            ➕ Add Department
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

                                                        <!-- Departments Grid -->
                                                        <div class="row">
                                                            <% if (departments !=null && !departments.isEmpty()) { for
                                                                (Department dept : departments) { %>
                                                                <div class="col-4">
                                                                    <div class="card">
                                                                        <h4>
                                                                            <%= dept.getName() %>
                                                                        </h4>
                                                                        <p class="text-muted">
                                                                            <%= dept.getDescription() %>
                                                                        </p>
                                                                        <div class="d-flex gap-2 mt-3">
                                                                            <button class="btn btn-sm btn-secondary"
                                                                                data-id="<%= dept.getId() %>"
                                                                                data-name="<%= dept.getName() %>"
                                                                                data-description="<%= dept.getDescription() %>"
                                                                                onclick="editDepartment(this)">
                                                                                Edit
                                                                            </button>
                                                                            <form
                                                                                action="<%=request.getContextPath()%>/department"
                                                                                method="post" style="display: inline;"
                                                                                onsubmit="return confirm('Are you sure?');">
                                                                                <input type="hidden" name="action"
                                                                                    value="delete">
                                                                                <input type="hidden" name="id"
                                                                                    value="<%= dept.getId() %>">
                                                                                <button type="submit"
                                                                                    class="btn btn-sm btn-danger">Delete</button>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <% } } else { %>
                                                                    <div class="col-12">
                                                                        <p class="text-center text-muted">No departments
                                                                            found</p>
                                                                    </div>
                                                                    <% } %>
                                                        </div>
                            </main>

                            <!-- Add Department Modal -->
                            <div id="addModal" class="modal">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h3 class="modal-title">Add Department</h3>
                                        <button class="modal-close" onclick="closeAddModal()">&times;</button>
                                    </div>
                                    <form action="<%=request.getContextPath()%>/department" method="post">
                                        <input type="hidden" name="action" value="add">
                                        <div class="form-group">
                                            <label class="form-label">Department Name *</label>
                                            <input type="text" class="form-control" name="name" required>
                                        </div>
                                        <div class="form-group">
                                            <label class="form-label">Description *</label>
                                            <textarea class="form-control" name="description" required></textarea>
                                        </div>
                                        <div class="d-flex gap-2">
                                            <button type="submit" class="btn btn-primary" style="flex: 1;">Add</button>
                                            <button type="button" class="btn btn-secondary" onclick="closeAddModal()"
                                                style="flex: 1;">Cancel</button>
                                        </div>
                                    </form>
                                </div>
                            </div>

                            <!-- Edit Department Modal -->
                            <div id="editModal" class="modal">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h3 class="modal-title">Edit Department</h3>
                                        <button class="modal-close" onclick="closeEditModal()">&times;</button>
                                    </div>
                                    <form action="<%=request.getContextPath()%>/department" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="id" id="editId">
                                        <div class="form-group">
                                            <label class="form-label">Department Name *</label>
                                            <input type="text" class="form-control" name="name" id="editName" required>
                                        </div>
                                        <div class="form-group">
                                            <label class="form-label">Description *</label>
                                            <textarea class="form-control" name="description" id="editDescription"
                                                required></textarea>
                                        </div>
                                        <div class="d-flex gap-2">
                                            <button type="submit" class="btn btn-success"
                                                style="flex: 1;">Update</button>
                                            <button type="button" class="btn btn-secondary" onclick="closeEditModal()"
                                                style="flex: 1;">Cancel</button>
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

                                function editDepartment(button) {
                                    const id = button.getAttribute('data-id');
                                    const name = button.getAttribute('data-name');
                                    const description = button.getAttribute('data-description');

                                    document.getElementById('editId').value = id;
                                    document.getElementById('editName').value = name;
                                    document.getElementById('editDescription').value = description;
                                    document.getElementById('editModal').classList.add('active');
                                }

                                function closeEditModal() {
                                    document.getElementById('editModal').classList.remove('active');
                                }

                                window.onclick = function (event) {
                                    if (event.target.classList.contains('modal')) {
                                        event.target.classList.remove('active');
                                    }
                                }
                            </script>
                        </body>

                        </html>