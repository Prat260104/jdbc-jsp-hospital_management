package com.hospital.servlet;

import com.hospital.dao.DepartmentDAO;
import com.hospital.model.Department;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class DepartmentServlet extends HttpServlet {
    private DepartmentDAO departmentDAO;

    @Override
    public void init() {
        departmentDAO = new DepartmentDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "add":
                    addDepartment(request, response);
                    break;
                case "update":
                    updateDepartment(request, response);
                    break;
                case "delete":
                    deleteDepartment(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/manage-departments.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("/admin/manage-departments.jsp").forward(request, response);
        }
    }

    private void addDepartment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        Department department = new Department(name, description);
        
        if (departmentDAO.addDepartment(department)) {
            request.getSession().setAttribute("success", "Department added successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to add department");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-departments.jsp");
    }

    private void updateDepartment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        Department department = new Department(id, name, description);
        
        if (departmentDAO.updateDepartment(department)) {
            request.getSession().setAttribute("success", "Department updated successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to update department");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-departments.jsp");
    }

    private void deleteDepartment(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (departmentDAO.deleteDepartment(id)) {
            request.getSession().setAttribute("success", "Department deleted successfully");
        } else {
            request.getSession().setAttribute("error", "Failed to delete department");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/manage-departments.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/manage-departments.jsp");
    }
}
