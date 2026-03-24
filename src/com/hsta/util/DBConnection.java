package com.hsta.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection class follows the Singleton Design Pattern.
 * Why Singleton? To ensure only ONE connection manager exists, 
 * saving memory and preventing multiple unnecessary connections.
 */
public class DBConnection {

    // The single instance of this class
    private static DBConnection instance = null;
    
    // Database credentials (Standard for local MySQL)
    private String url = "jdbc:mysql://localhost:3306/hsta_db?useSSL=false&allowPublicKeyRetrieval=true";
    private String user = "root";
    private String password = "Ravi@7892";

    // Private constructor so no other class can do: new DBConnection()
    private DBConnection() {
        try {
            // Loading the MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("DEBUG: MySQL Driver Loaded Successfully");
        } catch (ClassNotFoundException e) {
            System.out.println("ERROR: Driver not found: " + e.getMessage());
        }
    }

    /**
     * Static method to get the single instance of this class.
     * If instance doesn't exist, create it. Otherwise, return the existing one.
     */
    public static synchronized DBConnection getInstance() {
        if (instance == null) {
            instance = new DBConnection();
        }
        return instance;
    }

    /**
     * Method to establish and return a database connection.
     * @return Connection object
     */
    public Connection getConnection() {
        Connection conn = null;
        try {
            conn = DriverManager.getConnection(url, user, password);
            System.out.println("DEBUG: Database Connected Successfully to hsta_db");
        } catch (SQLException e) {
            System.out.println("ERROR: Connection Failed: " + e.getMessage());
        }
        return conn;
    }

    /**
     * Helper method to close a connection safely.
     * @param conn The connection to close
     */
    public void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("DEBUG: Connection Closed Safely");
            } catch (SQLException e) {
                System.out.println("ERROR: Failed to close connection: " + e.getMessage());
            }
        }
    }
}
