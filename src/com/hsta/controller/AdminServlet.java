package com.hsta.controller;

import com.hsta.model.SLAPolicyBean;
import com.hsta.model.TicketBean;
import com.hsta.model.UserBean;
import com.hsta.service.SLAService;
import com.hsta.service.TicketService;
import com.hsta.service.UserService;
import java.io.IOException;
import java.util.List;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * AdminServlet handles all administrative tasks:
 *  - Ticket listing and assignment
 *  - Agent management (add / list)
 *  - SLA configuration
 *  - Reports
 */
@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserService userService = new UserService();
    private TicketService ticketService = new TicketService();
    private SLAService slaService = new SLAService();

    /* ===== GET Requests ===== */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=Access Denied");
            return;
        }

        String action = request.getParameter("action");
        try {
            if ("list".equals(action)) {
                // Admin dashboard – show ALL tickets
                request.setAttribute("tickets", ticketService.getAllTickets());
                request.setAttribute("agents", userService.getAllAgents()); // for assign dropdowns
                request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);

            } else if ("listUsers".equals(action)) {
                // Manage Agents page
                request.setAttribute("users", userService.getAllAgents());
                request.getRequestDispatcher("admin/manageUsers.jsp").forward(request, response);

            } else if ("slaConfig".equals(action)) {
                request.setAttribute("policies", slaService.getAllPolicies());
                request.getRequestDispatcher("admin/slaConfig.jsp").forward(request, response);

            } else if ("reports".equals(action)) {
                // Compute report stats from ticket list
                List<TicketBean> all = ticketService.getAllTickets();
                int open = 0, inProgress = 0, resolved = 0, closed = 0, critical = 0, slaBreached = 0;
                long totalResolutionMs = 0;
                int resolvedCount = 0;
                long now = System.currentTimeMillis();

                for (TicketBean t : all) {
                    switch (t.getStatus()) {
                        case "OPEN":        open++;       break;
                        case "ASSIGNED":    // fall through – still open
                        case "IN_PROGRESS": inProgress++; break;
                        case "RESOLVED":    resolved++;   break;
                        case "CLOSED":      closed++;     break;
                    }
                    if ("CRITICAL".equals(t.getPriority())) critical++;
                    if (t.getSlaDeadline() != null && t.getSlaDeadline().getTime() < now
                            && !"RESOLVED".equals(t.getStatus()) && !"CLOSED".equals(t.getStatus())) {
                        slaBreached++;
                    }
                    if (t.getResolvedAt() != null && t.getCreatedAt() != null) {
                        totalResolutionMs += (t.getResolvedAt().getTime() - t.getCreatedAt().getTime());
                        resolvedCount++;
                    }
                }

                long avgResolutionHrs = resolvedCount > 0
                        ? (totalResolutionMs / resolvedCount) / (1000 * 60 * 60) : 0;

                // Calculate individual agent load
                List<UserBean> agents = userService.getAllAgents();
                for (UserBean a : agents) {
                    // Use a query-less way for now by counting in the list, 
                    // or better, fetch from DB
                    int load = ticketService.getTicketsByAgent(a.getUserId()).stream()
                            .filter(t -> !"RESOLVED".equals(t.getStatus()) && !"CLOSED".equals(t.getStatus()))
                            .mapToInt(e -> 1).sum();
                    a.setPassword(String.valueOf(load)); // Hack: reuse password field for load count in reports
                }

                request.setAttribute("allTickets",       all);
                request.setAttribute("totalTickets",     all.size());
                request.setAttribute("openTickets",      open);
                request.setAttribute("inProgressTickets", inProgress);
                request.setAttribute("resolvedTickets",  resolved);
                request.setAttribute("closedTickets",    closed);
                request.setAttribute("criticalTickets",  critical);
                request.setAttribute("slaBreached",      slaBreached);
                request.setAttribute("avgResolutionHrs", avgResolutionHrs);
                request.setAttribute("agentList",        agents);
                request.setAttribute("resolvedCount",    resolvedCount); // For avg display

                request.getRequestDispatcher("admin/reports.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    /* ===== POST Requests ===== */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("assignTicket".equals(action)) {
            // Manually assign a ticket to an agent
            int ticketId = Integer.parseInt(request.getParameter("ticketId"));
            int agentId  = Integer.parseInt(request.getParameter("agentId"));
            ticketService.assignTicket(ticketId, agentId);
            response.sendRedirect("AdminServlet?action=list&msg=Ticket+Assigned+Successfully");

        } else if ("updateSLA".equals(action)) {
            String priority      = request.getParameter("priority");
            int responseTime     = Integer.parseInt(request.getParameter("responseTime"));
            int resolutionTime   = Integer.parseInt(request.getParameter("resolutionTime"));

            SLAPolicyBean policy = new SLAPolicyBean();
            policy.setPriority(priority);
            policy.setResponseTimeHours(responseTime);
            policy.setResolutionTimeHours(resolutionTime);
            slaService.updatePolicy(policy);
            response.sendRedirect("AdminServlet?action=slaConfig&msg=SLA+Updated+Successfully");

        } else if ("addAgent".equals(action)) {
            // Admin adds a new agent account
            String name     = request.getParameter("name");
            String email    = request.getParameter("email");
            String password = request.getParameter("password");

            String result = userService.register(name, email, password, "AGENT");
            if ("SUCCESS".equals(result)) {
                response.sendRedirect("AdminServlet?action=listUsers&msg=Agent+Added+Successfully");
            } else {
                response.sendRedirect("AdminServlet?action=listUsers&error=" + result.replace(" ", "+"));
            }
        }
    }
}
