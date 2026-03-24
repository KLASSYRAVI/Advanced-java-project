package com.hsta.service;

import com.hsta.dao.TicketDAO;
import com.hsta.dao.UserDAO;
import com.hsta.dao.SLAPolicyDAO;
import com.hsta.model.TicketBean;
import com.hsta.model.UserBean;
import com.hsta.model.SLAPolicyBean;
import com.hsta.util.SLACalculator;
import java.util.Date;
import java.util.List;

/**
 * TicketService manages the ticket lifecycle including auto-assignment and SLA tracking.
 */
public class TicketService {
    private TicketDAO ticketDAO = new TicketDAO();
    private UserDAO userDAO = new UserDAO();
    private SLAPolicyDAO slaDAO = new SLAPolicyDAO();

    /**
     * Main business method to create a ticket with automation.
     */
    public boolean createTicket(TicketBean ticket) throws Exception {
        System.out.println("DEBUG: Starting createTicket logic for: " + ticket.getTitle());

        // a) Auto-assign priority based on keywords
        String content = (ticket.getTitle() + " " + ticket.getDescription()).toLowerCase();
        String priority = "LOW";
        if (content.contains("urgent") || content.contains("critical") || content.contains("server down") || content.contains("not working") || content.contains("crash")) {
            priority = "CRITICAL";
        } else if (content.contains("error") || content.contains("fail") || content.contains("broken") || content.contains("issue")) {
            priority = "HIGH";
        } else if (content.contains("slow") || content.contains("delay") || content.contains("problem")) {
            priority = "MEDIUM";
        }
        ticket.setPriority(priority);
        System.out.println("DEBUG: Auto-assigned priority: " + priority);

        // b) Fetch SLA policy
        SLAPolicyBean policy = slaDAO.getSLAByPriority(priority);
        if (policy == null) {
            // Fallback to HIGH if policy not found (safety)
            policy = slaDAO.getSLAByPriority("HIGH");
        }

        // c) Calculate SLA deadline
        if (policy != null) {
            Date deadline = SLACalculator.calculateDeadline(new Date(), policy.getResolutionTimeHours());
            ticket.setSlaDeadline(deadline);
        }

        // d) Check for duplicate ticket within 10 minutes
        if (ticketDAO.isDuplicateTicket(ticket.getRaisedBy(), ticket.getTitle())) {
            throw new Exception("Duplicate ticket detected! You already raised a ticket with this title in the last 10 minutes.");
        }

        // e) Load balancing: Find agent with least tickets
        List<UserBean> agents = userDAO.getAllAgents();
        int minTickets = Integer.MAX_VALUE;
        Integer bestAgentId = null;

        for (UserBean agent : agents) {
            int currentLoad = ticketDAO.getTicketCountByAgent(agent.getUserId());
            if (currentLoad < minTickets) {
                minTickets = currentLoad;
                bestAgentId = agent.getUserId();
            }
        }

        // f) Auto-assign if agent is found
        if (bestAgentId != null) {
            ticket.setAssignedTo(bestAgentId);
            ticket.setStatus("ASSIGNED");
            System.out.println("DEBUG: Auto-assigned to Agent ID: " + bestAgentId);
        } else {
            ticket.setStatus("OPEN");
        }

        // g) Save to DB
        return ticketDAO.createTicket(ticket);
    }

    public boolean updateStatus(int ticketId, String status) {
        return ticketDAO.updateTicketStatus(ticketId, status);
    }

    public boolean assignTicket(int ticketId, int agentId) {
        return ticketDAO.assignTicket(ticketId, agentId);
    }

    public List<TicketBean> getTicketsByUser(int userId) {
        return ticketDAO.getTicketsByUser(userId);
    }

    public List<TicketBean> getTicketsByAgent(int agentId) {
        return ticketDAO.getTicketsByAgent(agentId);
    }

    public List<TicketBean> getAllTickets() {
        return ticketDAO.getAllTickets();
    }
}
