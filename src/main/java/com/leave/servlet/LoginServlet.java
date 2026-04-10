package com.leave.servlet;

import com.leave.dao.EmployeeDao;
import com.leave.model.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Optional;

/**
 * Handles GET (show login page) and POST (process login) for /login.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final EmployeeDao employeeDao = new EmployeeDao();

    /** Show the login page. */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // If already logged in, redirect to dashboard
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("employee") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    /** Process login form submission. */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        // Basic input validation
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        Optional<Employee> result = employeeDao.authenticate(email.trim(), password.trim());

        if (result.isPresent()) {
            Employee emp = result.get();

            // Create session and store employee info
            HttpSession session = req.getSession(true);
            session.setAttribute("employee", emp);
            session.setAttribute("employeeId", emp.getId());
            session.setAttribute("employeeName", emp.getName());
            session.setAttribute("role", emp.getRole().name());
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            // Route based on role
            if (emp.getRole() == Employee.Role.ADMIN) {
                resp.sendRedirect(req.getContextPath() + "/adminPanel");
            } else {
                resp.sendRedirect(req.getContextPath() + "/dashboard");
            }
        } else {
            req.setAttribute("error", "Invalid email or password. Please try again.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}
