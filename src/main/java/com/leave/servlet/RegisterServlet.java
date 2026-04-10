package com.leave.servlet;

import com.leave.dao.EmployeeDao;
import com.leave.model.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Handles GET (show registration page) and POST (process registration) for /register.
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final EmployeeDao employeeDao = new EmployeeDao();

    /** Show the registration page. */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    /** Process registration form submission. */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name     = req.getParameter("name");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirmPassword");

        // ── Validation ────────────────────────────────────────────────────────
        if (name == null || name.isBlank()) {
            req.setAttribute("error", "Name is required.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (email == null || !email.contains("@")) {
            req.setAttribute("error", "A valid email address is required.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (password == null || password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (employeeDao.emailExists(email.trim())) {
            req.setAttribute("error", "An account with this email already exists.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // ── Persist ───────────────────────────────────────────────────────────
        // In production: hash the password (BCrypt, etc.) before saving.
        Employee employee = new Employee(
                name.trim(),
                email.trim(),
                password,           // store hashed in production
                Employee.Role.EMPLOYEE
        );

        int newId = employeeDao.save(employee);
        if (newId > 0) {
            req.setAttribute("success", "Registration successful! Please log in.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Registration failed due to a server error. Please try again.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}
