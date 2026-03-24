package com.hsta.model;

import java.io.Serializable;
import java.util.Date;

/**
 * TicketBean represents a support ticket raised by a user.
 * It tracks the lifecycle and priority of an issue.
 */
public class TicketBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private int ticketId; // Unique ticket ID
    private String title; // Subject of the ticket
    private String description; // Detailed problem description
    private String category; // Software, Hardware, etc.
    private String priority; // LOW, MEDIUM, HIGH, CRITICAL
    private String status; // OPEN, ASSIGNED, IN_PROGRESS, RESOLVED, CLOSED
    private int raisedBy; // FK pointing to UserBean (User)
    private Integer assignedTo; // FK pointing to UserBean (Agent) - nullable
    private Date createdAt; // When the ticket was created
    private Date slaDeadline; // Deadline for resolution
    private Date resolvedAt; // When it was officially resolved

    // No-arg constructor
    public TicketBean() {}

    // All-arg constructor
    public TicketBean(int ticketId, String title, String description, String category, String priority, String status, 
                      int raisedBy, Integer assignedTo, Date createdAt, Date slaDeadline, Date resolvedAt) {
        this.ticketId = ticketId;
        this.title = title;
        this.description = description;
        this.category = category;
        this.priority = priority;
        this.status = status;
        this.raisedBy = raisedBy;
        this.assignedTo = assignedTo;
        this.createdAt = createdAt;
        this.slaDeadline = slaDeadline;
        this.resolvedAt = resolvedAt;
    }

    // Getters and Setters
    public int getTicketId() { return ticketId; } // Retrieves ticket ID
    public void setTicketId(int ticketId) { this.ticketId = ticketId; } // Sets ticket ID

    public String getTitle() { return title; } // Retrieves ticket title
    public void setTitle(String title) { this.title = title; } // Sets ticket title

    public String getDescription() { return description; } // Retrieves details
    public void setDescription(String description) { this.description = description; } // Sets details

    public String getCategory() { return category; } // Retrieves category
    public void setCategory(String category) { this.category = category; } // Sets category

    public String getPriority() { return priority; } // Retrieves priority level
    public void setPriority(String priority) { this.priority = priority; } // Sets priority level

    public String getStatus() { return status; } // Retrieves workflow status
    public void setStatus(String status) { this.status = status; } // Sets workflow status

    public int getRaisedBy() { return raisedBy; } // Retrieves ID of user who raised it
    public void setRaisedBy(int raisedBy) { this.raisedBy = raisedBy; } // Sets user ID

    public Integer getAssignedTo() { return assignedTo; } // Retrieves ID of agent assigned
    public void setAssignedTo(Integer assignedTo) { this.assignedTo = assignedTo; } // Sets agent ID

    public Date getCreatedAt() { return createdAt; } // Retrieves creation date
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; } // Sets creation date

    public Date getSlaDeadline() { return slaDeadline; } // Retrieves SLA deadline
    public void setSlaDeadline(Date slaDeadline) { this.slaDeadline = slaDeadline; } // Sets SLA deadline

    public Date getResolvedAt() { return resolvedAt; } // Retrieves resolution timestamp
    public void setResolvedAt(Date resolvedAt) { this.resolvedAt = resolvedAt; } // Sets resolution timestamp

    @Override
    public String toString() {
        return "TicketBean [ticketId=" + ticketId + ", title=" + title + ", status=" + status + "]";
    }
}
