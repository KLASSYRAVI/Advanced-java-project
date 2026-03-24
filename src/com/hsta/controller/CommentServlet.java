package com.hsta.controller;

import com.hsta.model.CommentBean;
import com.hsta.dao.CommentDAO;
import com.hsta.service.TicketService;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * CommentServlet handles adding messages to tickets.
 */
@WebServlet("/CommentServlet")
public class CommentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CommentDAO commentDAO = new CommentDAO();
    private TicketService ticketService = new TicketService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int ticketId = Integer.parseInt(request.getParameter("ticketId"));
        String text = request.getParameter("commentText");
        String statusUpdate = request.getParameter("statusUpdate");

        // Validation
        if (text == null || text.trim().isEmpty()) {
            response.sendRedirect("TicketServlet?action=view&id=" + ticketId + "&error=Empty comment");
            return;
        }

        CommentBean comment = new CommentBean();
        comment.setTicketId(ticketId);
        comment.setCommentedBy(userId);
        comment.setCommentText(text);

        commentDAO.addComment(comment);

        // Optional status update (mainly for Agents)
        if (statusUpdate != null && !statusUpdate.isEmpty()) {
            ticketService.updateStatus(ticketId, statusUpdate);
        }

        System.out.println("DEBUG: Comment added to ticket " + ticketId);
        response.sendRedirect("TicketServlet?action=view&id=" + ticketId);
    }
}
