package com.leave.servlet;

import com.leave.dao.LeaveDao;
import com.leave.model.LeaveRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Returns the current employee's leave history to viewLeaves.jsp.
 */
@WebServlet("/viewLeaves")
public class ViewLeaveServlet extends HttpServlet {

    private final LeaveDao leaveDao = new LeaveDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("employee") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Admins should use the admin panel
        String role = (String) session.getAttribute("role");
        if ("ADMIN".equals(role)) {
            resp.sendRedirect(req.getContextPath() + "/adminPanel");
            return;
        }

        int employeeId = (int) session.getAttribute("employeeId");

        List<LeaveRequest> leaves = leaveDao.findByEmployee(employeeId);
        long[] counts = leaveDao.countByStatus(employeeId);

        req.setAttribute("leaves",    leaves);
        req.setAttribute("pending",   counts[0]);
        req.setAttribute("approved",  counts[1]);
        req.setAttribute("rejected",  counts[2]);

        // Pass-through success message from redirect
        String success = req.getParameter("success");
        if (success != null) req.setAttribute("success", success);

        req.getRequestDispatcher("/viewLeaves.jsp").forward(req, resp);
    }
}
