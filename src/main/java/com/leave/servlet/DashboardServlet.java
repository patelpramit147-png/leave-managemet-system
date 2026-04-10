package com.leave.servlet;

import com.leave.dao.LeaveDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Employee dashboard — shows leave count summary.
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final LeaveDao leaveDao = new LeaveDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("employee") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if ("ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/adminPanel");
            return;
        }

        int employeeId = (int) session.getAttribute("employeeId");
        long[] counts  = leaveDao.countByStatus(employeeId);

        req.setAttribute("pending",  counts[0]);
        req.setAttribute("approved", counts[1]);
        req.setAttribute("rejected", counts[2]);

        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}
