package com.hsta.controller;

import com.hsta.model.TicketBean;
import com.hsta.service.TicketService;
import com.hsta.service.KnowledgeBaseService;
import com.hsta.dao.CommentDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * TicketServlet handles all ticket-related operations for Users and Agents.
 * URL Pattern: /TicketServlet
 */
@WebServlet("/TicketServlet")
public class TicketServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TicketService ticketService = new TicketService();
    private CommentDAO commentDAO = new CommentDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String role = (String) session.getAttribute("userRole");
        String action = request.getParameter("action");

        System.out.println("DEBUG: TicketServlet doGet action: " + action + " for " + role);

        try {
            if ("list".equals(action)) {
                List<TicketBean> tickets;
                if ("USER".equals(role)) {
                    tickets = ticketService.getTicketsByUser(userId);
                    request.setAttribute("tickets", tickets);
                    request.getRequestDispatcher("user/dashboard.jsp").forward(request, response);
                } else if ("AGENT".equals(role)) {
                    tickets = ticketService.getTicketsByAgent(userId);
                    request.setAttribute("tickets", tickets);
                    request.getRequestDispatcher("agent/dashboard.jsp").forward(request, response);
                } else {
                    tickets = ticketService.getAllTickets();
                    request.setAttribute("tickets", tickets);
                    response.sendRedirect("AdminServlet?action=list");
                }
            } else if ("view".equals(action)) {
                int ticketId = Integer.parseInt(request.getParameter("id"));
                TicketBean ticket = ticketService.getAllTickets().stream()
                        .filter(t -> t.getTicketId() == ticketId).findFirst().orElse(null);
                
                request.setAttribute("ticket", ticket);
                request.setAttribute("comments", commentDAO.getCommentsByTicket(ticketId));
                request.getRequestDispatcher("user/ticketDetail.jsp").forward(request, response);
            } else if ("form".equals(action)) {
                request.getRequestDispatcher("user/raiseTicket.jsp").forward(request, response);
            } else if ("close".equals(action)) {
                int ticketId = Integer.parseInt(request.getParameter("id"));
                ticketService.updateStatus(ticketId, "CLOSED");
                response.sendRedirect("TicketServlet?action=list");
            } else if ("reopen".equals(action)) {
                int ticketId = Integer.parseInt(request.getParameter("id"));
                ticketService.updateStatus(ticketId, "OPEN");
                response.sendRedirect("TicketServlet?action=list");
            }
        } catch (Exception e) {
            System.out.println("ERROR in TicketServlet doGet: " + e.getMessage());
            response.sendRedirect("error.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String category = request.getParameter("category");

        // Validation
        if (title == null || title.trim().isEmpty()) {
            request.setAttribute("error", "Title is required");
            request.getRequestDispatcher("user/raiseTicket.jsp").forward(request, response);
            return;
        }

        TicketBean ticket = new TicketBean();
        ticket.setTitle(title);
        ticket.setDescription(description);
        ticket.setCategory(category);
        ticket.setRaisedBy(userId);

        try {
            boolean success = ticketService.createTicket(ticket);
            if (success) {
                response.sendRedirect("TicketServlet?action=list&msg=Ticket Raised Successfully");
            } else {
                throw new Exception("Failed to create ticket");
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Ticket Creation Exception - " + e.getMessage());
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("user/raiseTicket.jsp").forward(request, response);
        }
    }
}
