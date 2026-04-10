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
 * Admin panel — shows all leave requests with approve/reject actions.
 */
@WebServlet("/adminPanel")
public class AdminPanelServlet extends HttpServlet {

    private final LeaveDao leaveDao = new LeaveDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("employee") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        List<LeaveRequest> allLeaves     = leaveDao.findAll();
        List<LeaveRequest> pendingLeaves = leaveDao.findPending();

        req.setAttribute("allLeaves",     allLeaves);
        req.setAttribute("pendingLeaves", pendingLeaves);
        req.setAttribute("totalCount",    allLeaves.size());
        req.setAttribute("pendingCount",  pendingLeaves.size());

        // Pass-through messages
        String success = req.getParameter("success");
        String error   = req.getParameter("error");
        if (success != null) req.setAttribute("success", success);
        if (error   != null) req.setAttribute("error",   error);

        req.getRequestDispatcher("/adminPanel.jsp").forward(req, resp);
    }
}
