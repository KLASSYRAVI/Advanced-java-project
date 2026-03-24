# HSTA Project - Viva Preparation Guide

This guide contains short, student-friendly answers to common viva questions about the Helpdesk Support Ticket Automation project.

### 1. What is MVC 2 and why use it?
**Answer:** MVC 2 (Model-View-Controller) is a design pattern that separates the application into three layers:
- **Model:** Handles data (JavaBeans + DAOs).
- **View:** Handles UI (JSPs).
- **Controller:** Handles logic and flow (Servlets).
**Why?** It makes the code modular, easier to maintain, and separates the design from the business logic.

### 2. Why can't JSP directly access the database?
**Answer:** In MVC 2, JSPs are only for display. If we write SQL in JSP, it becomes "Spaghetti Code" which is hard to debug and insecure. The Controller should fetch data and pass it to the JSP.

### 3. What is DAO pattern? Why not write SQL in Servlet?
**Answer:** DAO (Data Access Object) centralizes all database code in one place. We don't write SQL in Servlets so that if we change the database (e.g., from MySQL to Oracle), we only need to change the DAO classes, not the Servlets.

### 4. What is Singleton? Where did you use it?
**Answer:** Singleton is a design pattern that ensures a class has only one instance. I used it in `DBConnection.java`. This prevents opening multiple unnecessary connections to the database, saving system resources.

### 5. How does auto-priority assignment work?
**Answer:** It works by scanning the ticket title and description for specific keywords. For example, if the user types "server down" or "urgent", the `TicketService` detects these words and automatically sets the priority to **CRITICAL**.

### 6. How is SLA deadline calculated?
**Answer:** Based on the priority, the system fetches the resolution time (in hours) from the `SLA_POLICY` table. The `SLACalculator` then adds these hours to the current time to set the `sla_deadline`.

### 7. How do you prevent duplicate tickets?
**Answer:** Before saving a ticket, the `TicketService` calls `isDuplicateTicket()` in the DAO. It checks if the same user has raised a ticket with the exact same title in the last 10 minutes.

### 8. How does role-based access work?
**Answer:** When a user logs in, their role (USER, AGENT, or ADMIN) is stored in the `HttpSession`. Every Servlet checks this session role before performing any action. If a non-admin tries to access admin pages, they are redirected to the login page.

### 9. What is PreparedStatement vs Statement?
**Answer:** `PreparedStatement` is pre-compiled, making it faster for repeated queries. More importantly, it prevents **SQL Injection** attacks by using placeholders (`?`) instead of direct string concatenation.

### 10. Who can close/reopen a ticket?
**Answer:** Only the **USER** who raised the ticket can close it (after it is resolved) or reopen it (if they are not satisfied). Agents can only change the status to "RESOLVED".

### 11. Explain the full ticket lifecycle.
**Answer:** 
1. **OPEN:** Ticket is raised by User (Auto-assigned priority).
2. **ASSIGNED:** System auto-assigns it to the agent with the least workload.
3. **IN_PROGRESS:** Agent starts working on it.
4. **RESOLVED:** Agent completes the work.
5. **CLOSED:** User confirms and closes the ticket.

### 12. What happens when no agent is available?
**Answer:** The ticket remains in **OPEN** status. The Admin can later manually assign it using the Admin Dashboard.

### 13. Explain any 3 foreign key relationships in your DB.
**Answer:**
- `TICKET.raised_by` -> `USER.user_id`: Links ticket to the user who created it.
- `COMMENT.ticket_id` -> `TICKET.ticket_id`: Links a comment to its specific ticket.
- `KNOWLEDGE_BASE.created_by` -> `USER.user_id`: Links an article to the agent/admin who wrote it.

### 14. Explain session management in your project.
**Answer:** I used `HttpSession` to keep track of the logged-in user across different pages. It stores the `userId`, `userName`, and `userRole`. This session expires after 30 minutes of inactivity (configured in `web.xml`).
