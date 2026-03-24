package com.hsta.model;

import java.io.Serializable;
import java.util.Date;

/**
 * UserBean represents the participant in the Helpdesk.
 * It stores profile and authentication data.
 */
public class UserBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private int userId; // Unique identifier for the user
    private String name; // Full name of the user
    private String email; // Login email (unique)
    private String password; // Plain text password
    private String role; // USER, AGENT, or ADMIN
    private Date createdAt; // Registration timestamp

    // No-arg constructor (Essential for JavaBeans)
    public UserBean() {}

    // All-arg constructor (Convenience for manual creation)
    public UserBean(int userId, String name, String email, String password, String role, Date createdAt) {
        this.userId = userId;
        this.name = name;
        this.email = email;
        this.password = password;
        this.role = role;
        this.createdAt = createdAt;
    }

    // Getters and Setters with comments for each
    public int getUserId() { return userId; } // Retrieves the user profile ID
    public void setUserId(int userId) { this.userId = userId; } // Sets the user profile ID

    public String getName() { return name; } // Retrieves the user's full name
    public void setName(String name) { this.name = name; } // Sets the user's full name

    public String getEmail() { return email; } // Retrieves the login email
    public void setEmail(String email) { this.email = email; } // Sets the login email

    public String getPassword() { return password; } // Retrieves the user password
    public void setPassword(String password) { this.password = password; } // Sets the user password

    public String getRole() { return role; } // Retrieves the user role (USER/AGENT/ADMIN)
    public void setRole(String role) { this.role = role; } // Sets the user role

    public Date getCreatedAt() { return createdAt; } // Retrieves the registration date
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; } // Sets the registration date

    @Override
    public String toString() {
        return "UserBean [userId=" + userId + ", name=" + name + ", role=" + role + "]";
    }
}
