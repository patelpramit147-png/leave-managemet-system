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

/**
 * Admin-only: approves a leave request.
 * Expects POST with parameter leaveId.
 */
@WebServlet("/approveLeave")
public class ApproveLeaveServlet extends HttpServlet {

    private final LeaveDao leaveDao = new LeaveDao();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req, resp)) return;

        String leaveIdStr = req.getParameter("leaveId");
        if (leaveIdStr == null || leaveIdStr.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/adminPanel?error=Invalid+request");
            return;
        }

        try {
            int leaveId = Integer.parseInt(leaveIdStr.trim());
            boolean success = leaveDao.updateStatus(leaveId, LeaveRequest.Status.APPROVED);
            if (success) {
                resp.sendRedirect(req.getContextPath() + "/adminPanel?success=Leave+approved+successfully");
            } else {
                resp.sendRedirect(req.getContextPath() + "/adminPanel?error=Could+not+approve+leave");
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/adminPanel?error=Invalid+leave+ID");
        }
    }

    private boolean isAdmin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("employee") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return false;
        }
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return false;
        }
        return true;
    }
}
