package com.hsta.controller;

import com.hsta.model.UserBean;
import com.hsta.service.UserService;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * LoginServlet handles authentication and session management.
 * URL Pattern: /LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserService userService = new UserService();

    /**
     * Handles logout and display of login page.
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate(); // Clear session data
            }
            System.out.println("DEBUG: User logged out");
            response.sendRedirect("login.jsp?msg=Logged out successfully");
        } else {
            // Default: show login page
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    /**
     * Handles login form submission.
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Simple validation
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Email and Password are required!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        System.out.println("DEBUG: Login attempt for " + email);
        UserBean user = userService.login(email, password);

        if (user != null) {
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("userRole", user.getRole());
            
            System.out.println("DEBUG: Login success. Redirecting " + user.getRole());
            
            // Redirect based on role
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("AdminServlet?action=list");
            } else if ("AGENT".equals(user.getRole())) {
                response.sendRedirect("TicketServlet?action=list");
            } else {
                response.sendRedirect("TicketServlet?action=list");
            }
        } else {
            System.out.println("DEBUG: Login failed for " + email);
            request.setAttribute("error", "Invalid email or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
