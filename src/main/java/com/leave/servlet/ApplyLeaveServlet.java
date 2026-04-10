package com.leave.servlet;

import com.leave.dao.EmployeeDao;
import com.leave.dao.LeaveDao;
import com.leave.model.Employee;
import com.leave.model.LeaveRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Optional;

/**
 * Handles GET (show apply-leave form) and POST (submit leave request).
 */
@WebServlet("/applyLeave")
public class ApplyLeaveServlet extends HttpServlet {

    private final EmployeeDao employeeDao = new EmployeeDao();
    private final LeaveDao    leaveDao    = new LeaveDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isEmployee(req, resp)) return;
        req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!isEmployee(req, resp)) return;

        HttpSession session = req.getSession(false);
        int employeeId = (int) session.getAttribute("employeeId");

        String fromStr = req.getParameter("fromDate");
        String toStr   = req.getParameter("toDate");
        String reason  = req.getParameter("reason");

        // ── Validation ────────────────────────────────────────────────────────
        if (fromStr == null || toStr == null || reason == null || reason.isBlank()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
            return;
        }

        LocalDate fromDate;
        LocalDate toDate;
        try {
            fromDate = LocalDate.parse(fromStr);
            toDate   = LocalDate.parse(toStr);
        } catch (Exception e) {
            req.setAttribute("error", "Invalid date format.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
            return;
        }

        if (toDate.isBefore(fromDate)) {
            req.setAttribute("error", "End date cannot be before start date.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
            return;
        }
        if (fromDate.isBefore(LocalDate.now())) {
            req.setAttribute("error", "Leave cannot be applied for past dates.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
            return;
        }

        // ── Persist ───────────────────────────────────────────────────────────
        Optional<Employee> empOpt = employeeDao.findById(employeeId);
        if (empOpt.isEmpty()) {
            req.setAttribute("error", "Session expired. Please log in again.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
            return;
        }

        LeaveRequest leave = new LeaveRequest(empOpt.get(), fromDate, toDate, reason.trim());
        int savedId = leaveDao.save(leave);

        if (savedId > 0) {
            resp.sendRedirect(req.getContextPath() + "/viewLeaves?success=Leave+applied+successfully");
        } else {
            req.setAttribute("error", "Failed to submit leave request. Please try again.");
            req.getRequestDispatcher("/applyLeave.jsp").forward(req, resp);
        }
    }

    // ── Guard: only EMPLOYEE role allowed ─────────────────────────────────────
    private boolean isEmployee(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("employee") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        String role = (String) session.getAttribute("role");
        if ("ADMIN".equals(role)) {
            resp.sendRedirect(req.getContextPath() + "/adminPanel");
            return false;
        }
        return true;
    }
}
