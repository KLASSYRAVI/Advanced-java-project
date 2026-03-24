package com.hsta.controller;

import com.hsta.model.SLAPolicyBean;
import com.hsta.model.TicketBean;
import com.hsta.model.UserBean;
import com.hsta.service.SLAService;
import com.hsta.service.TicketService;
import com.hsta.service.UserService;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * AdminServlet handles administrative tasks including user management and SLA config.
 */
@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserService userService = new UserService();
    private TicketService ticketService = new TicketService();
    private SLAService slaService = new SLAService();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=Access Denied");
            return;
        }

        String action = request.getParameter("action");
        try {
            if ("list".equals(action)) {
                request.setAttribute("tickets", ticketService.getAllTickets());
                request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);
            } else if ("listUsers".equals(action)) {
                request.setAttribute("users", userService.getAllAgents()); // Simplified for agents only
                request.getRequestDispatcher("admin/manageUsers.jsp").forward(request, response);
            } else if ("slaConfig".equals(action)) {
                request.setAttribute("policies", slaService.getAllPolicies());
                request.getRequestDispatcher("admin/slaConfig.jsp").forward(request, response);
            } else if ("reports".equals(action)) {
                request.getRequestDispatcher("admin/reports.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace(); // Print stack trace for better debugging
            response.sendRedirect("error.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("assignTicket".equals(action)) {
            int ticketId = Integer.parseInt(request.getParameter("ticketId"));
            int agentId = Integer.parseInt(request.getParameter("agentId"));
            ticketService.assignTicket(ticketId, agentId);
            response.sendRedirect("AdminServlet?action=list&msg=Ticket Assigned");
        } else if ("updateSLA".equals(action)) {
            String priority = request.getParameter("priority");
            int responseTime = Integer.parseInt(request.getParameter("responseTime"));
            int resolutionTime = Integer.parseInt(request.getParameter("resolutionTime"));
            
            SLAPolicyBean policy = new SLAPolicyBean();
            policy.setPriority(priority);
            policy.setResponseTimeHours(responseTime);
            policy.setResolutionTimeHours(resolutionTime);
            
            slaService.updatePolicy(policy);
            response.sendRedirect("AdminServlet?action=slaConfig&msg=SLA Updated");
        }
    }
}
