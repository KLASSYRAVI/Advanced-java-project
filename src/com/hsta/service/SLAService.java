package com.hsta.service;

import com.hsta.dao.SLAPolicyDAO;
import com.hsta.model.SLAPolicyBean;
import com.hsta.model.TicketBean;
import com.hsta.util.SLACalculator;
import java.util.ArrayList;
import java.util.List;

/**
 * SLAService handles business rules for breach checking and policy updates.
 */
public class SLAService {
    private SLAPolicyDAO policyDAO = new SLAPolicyDAO();

    public SLAPolicyBean getPolicyByPriority(String priority) {
        return policyDAO.getSLAByPriority(priority);
    }

    public boolean checkBreach(TicketBean ticket) {
        return SLACalculator.isBreached(ticket.getSlaDeadline());
    }

    /**
     * Filters a list of tickets to find those that missed their deadline.
     */
    public List<TicketBean> getBreachedTickets(List<TicketBean> tickets) {
        List<TicketBean> breached = new ArrayList<>();
        for (TicketBean t : tickets) {
            if (checkBreach(t) && !t.getStatus().equals("RESOLVED") && !t.getStatus().equals("CLOSED")) {
                breached.add(t);
            }
        }
        return breached;
    }

    public boolean updatePolicy(SLAPolicyBean policy) {
        return policyDAO.updateSLAPolicy(policy);
    }
    
    public List<SLAPolicyBean> getAllPolicies() {
        return policyDAO.getAllPolicies();
    }
}
