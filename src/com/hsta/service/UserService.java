package com.hsta.service;

import com.hsta.dao.UserDAO;
import com.hsta.model.UserBean;
import java.util.List;

/**
 * UserService provides business logic for user management and authentication.
 */
public class UserService {
    private UserDAO userDAO = new UserDAO();

    /**
     * Authenticates a user.
     */
    public UserBean login(String email, String password) {
        // Business Rule: Standard login check
        return userDAO.validateUser(email, password);
    }

    /**
     * Registers a new user. Returns status message.
     */
    public String register(String name, String email, String password, String role) {
        if (userDAO.isEmailExists(email)) {
            return "Email already registered!";
        }
        
        UserBean user = new UserBean();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);
        
        boolean success = userDAO.registerUser(user);
        return success ? "SUCCESS" : "Registration failed! Please try again.";
    }

    /**
     * Retrieves all available support agents.
     */
    public List<UserBean> getAllAgents() {
        return userDAO.getAllAgents();
    }

    /**
     * Fetches details of a specific user.
     */
    public UserBean getUserById(int id) {
        return userDAO.getUserById(id);
    }
}
