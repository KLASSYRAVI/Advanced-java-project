package com.hsta.model;

import java.io.Serializable;

/**
 * SLAPolicyBean stores the response and resolution time rules for each priority.
 */
public class SLAPolicyBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private int policyId; // Unique ID for the policy
    private String priority; // Priority name (LOW, MEDIUM, etc.)
    private int responseTimeHours; // Max hours to respond
    private int resolutionTimeHours; // Max hours to resolve

    // No-arg constructor
    public SLAPolicyBean() {}

    // All-arg constructor
    public SLAPolicyBean(int policyId, String priority, int responseTimeHours, int resolutionTimeHours) {
        this.policyId = policyId;
        this.priority = priority;
        this.responseTimeHours = responseTimeHours;
        this.resolutionTimeHours = resolutionTimeHours;
    }

    // Getters and Setters
    public int getPolicyId() { return policyId; } // Retrieves policy ID
    public void setPolicyId(int policyId) { this.policyId = policyId; } // Sets policy ID

    public String getPriority() { return priority; } // Retrieves priority level
    public void setPriority(String priority) { this.priority = priority; } // Sets priority level

    public int getResponseTimeHours() { return responseTimeHours; } // Retrieves response hours
    public void setResponseTimeHours(int responseTimeHours) { this.responseTimeHours = responseTimeHours; } // Sets response hours

    public int getResolutionTimeHours() { return resolutionTimeHours; } // Retrieves resolution hours
    public void setResolutionTimeHours(int resolutionTimeHours) { this.resolutionTimeHours = resolutionTimeHours; } // Sets resolution hours

    @Override
    public String toString() {
        return "SLAPolicyBean [priority=" + priority + ", resolution=" + resolutionTimeHours + "h]";
    }
}
