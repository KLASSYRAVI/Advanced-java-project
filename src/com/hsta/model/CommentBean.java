package com.hsta.model;

import java.io.Serializable;
import java.util.Date;

/**
 * CommentBean stores conversational notes on a ticket.
 */
public class CommentBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private int commentId; // Unique ID for the comment
    private int ticketId; // Ticket reference
    private int commentedBy; // User ID who wrote this
    private String commentText; // Actual message content
    private Date commentedAt; // Timestamp when it was written

    // No-arg constructor
    public CommentBean() {}

    // All-arg constructor
    public CommentBean(int commentId, int ticketId, int commentedBy, String commentText, Date commentedAt) {
        this.commentId = commentId;
        this.ticketId = ticketId;
        this.commentedBy = commentedBy;
        this.commentText = commentText;
        this.commentedAt = commentedAt;
    }

    // Getters and Setters
    public int getCommentId() { return commentId; } // Retrieves comment ID
    public void setCommentId(int commentId) { this.commentId = commentId; } // Sets comment ID

    public int getTicketId() { return ticketId; } // Retrieves ticket reference
    public void setTicketId(int ticketId) { this.ticketId = ticketId; } // Sets ticket reference

    public int getCommentedBy() { return commentedBy; } // Retrieves ID of commenter
    public void setCommentedBy(int commentedBy) { this.commentedBy = commentedBy; } // Sets ID of commenter

    public String getCommentText() { return commentText; } // Retrieves message content
    public void setCommentText(String commentText) { this.commentText = commentText; } // Sets message content

    public Date getCommentedAt() { return commentedAt; } // Retrieves timestamp
    public void setCommentedAt(Date commentedAt) { this.commentedAt = commentedAt; } // Sets timestamp

    @Override
    public String toString() {
        return "CommentBean [commentId=" + commentId + ", ticketId=" + ticketId + "]";
    }
}
