package com.hsta.dao;

import com.hsta.model.UserBean;
import com.hsta.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * UserDAO handles all Database operations related to the USER table.
 */
public class UserDAO {

    /**
     * Validates user credentials for login.
     * @param email User's email
     * @param password User's password
     * @return UserBean if valid, null otherwise
     */
    public UserBean validateUser(String email, String password) {
        UserBean user = null;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM USER WHERE email = ? AND password = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, email);
            pst.setString(2, password);
            
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                user = new UserBean(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("role"),
                    rs.getTimestamp("created_at")
                );
                System.out.println("DEBUG: User validated - " + user.getEmail());
            }
        } catch (SQLException e) {
            System.out.println("ERROR in validateUser: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return user;
    }

    /**
     * Registers a new user into the database.
     * @param user The user details
     * @return true if success
     */
    public boolean registerUser(UserBean user) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "INSERT INTO USER (name, email, password, role) VALUES (?, ?, ?, ?)";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, user.getName());
            pst.setString(2, user.getEmail());
            pst.setString(3, user.getPassword());
            pst.setString(4, user.getRole());
            
            int rows = pst.executeUpdate();
            success = (rows > 0);
            System.out.println("DEBUG: User registered - " + user.getEmail());
        } catch (SQLException e) {
            System.out.println("ERROR in registerUser: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Fetches a user by their unique ID.
     */
    public UserBean getUserById(int userId) {
        UserBean user = null;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM USER WHERE user_id = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                user = new UserBean(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("role"),
                    rs.getTimestamp("created_at")
                );
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getUserById: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return user;
    }

    /**
     * Fetches all users with the role 'AGENT'.
     */
    public List<UserBean> getAllAgents() {
        List<UserBean> agents = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM USER WHERE role = 'AGENT'";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                agents.add(new UserBean(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("role"),
                    rs.getTimestamp("created_at")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getAllAgents: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return agents;
    }

    /**
     * Fetches all registered users.
     */
    public List<UserBean> getAllUsers() {
        List<UserBean> users = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM USER";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                users.add(new UserBean(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("role"),
                    rs.getTimestamp("created_at")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getAllUsers: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return users;
    }

    /**
     * Checks if an email is already registered in the system.
     */
    public boolean isEmailExists(String email) {
        boolean exists = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT 1 FROM USER WHERE email = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();
            exists = rs.next();
        } catch (SQLException e) {
            System.out.println("ERROR in isEmailExists: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return exists;
    }
}
