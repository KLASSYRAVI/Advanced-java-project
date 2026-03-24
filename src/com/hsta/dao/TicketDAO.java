package com.hsta.dao;

import com.hsta.model.TicketBean;
import com.hsta.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * TicketDAO handles database operations for the TICKET table.
 */
public class TicketDAO {

    /**
     * Inserts a new ticket into the database.
     */
    public boolean createTicket(TicketBean ticket) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "INSERT INTO TICKET (title, description, category, priority, status, raised_by, assigned_to, sla_deadline) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, ticket.getTitle());
            pst.setString(2, ticket.getDescription());
            pst.setString(3, ticket.getCategory());
            pst.setString(4, ticket.getPriority());
            pst.setString(5, ticket.getStatus());
            pst.setInt(6, ticket.getRaisedBy());
            if (ticket.getAssignedTo() != null) {
                pst.setInt(7, ticket.getAssignedTo());
            } else {
                pst.setNull(7, java.sql.Types.INTEGER);
            }
            pst.setTimestamp(8, ticket.getSlaDeadline() != null ? new Timestamp(ticket.getSlaDeadline().getTime()) : null);
            
            int rows = pst.executeUpdate();
            success = (rows > 0);
            System.out.println("DEBUG: Ticket created - " + ticket.getTitle());
        } catch (SQLException e) {
            System.out.println("ERROR in createTicket: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Retrieves a single ticket by its ID.
     */
    public TicketBean getTicketById(int ticketId) {
        TicketBean ticket = null;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM TICKET WHERE ticket_id = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, ticketId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                ticket = mapResultSetToTicket(rs);
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getTicketById: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return ticket;
    }

    /**
     * Fetches all tickets raised by a specific user.
     */
    public List<TicketBean> getTicketsByUser(int userId) {
        List<TicketBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM TICKET WHERE raised_by = ? ORDER BY created_at DESC";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToTicket(rs));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getTicketsByUser: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }

    /**
     * Fetches all tickets assigned to a specific agent.
     */
    public List<TicketBean> getTicketsByAgent(int agentId) {
        List<TicketBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM TICKET WHERE assigned_to = ? ORDER BY status ASC, created_at DESC";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, agentId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToTicket(rs));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getTicketsByAgent: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }

    /**
     * Updates the status of a ticket.
     */
    public boolean updateTicketStatus(int ticketId, String status) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "UPDATE TICKET SET status = ? " + (status.equals("RESOLVED") ? ", resolved_at = NOW() " : "") + "WHERE ticket_id = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, status);
            pst.setInt(2, ticketId);
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in updateTicketStatus: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Assigns a ticket to an agent and sets status to ASSIGNED.
     */
    public boolean assignTicket(int ticketId, int agentId) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "UPDATE TICKET SET assigned_to = ?, status = 'ASSIGNED' WHERE ticket_id = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, agentId);
            pst.setInt(2, ticketId);
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in assignTicket: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Fetches every single ticket in the system (Admin view).
     */
    public List<TicketBean> getAllTickets() {
        List<TicketBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM TICKET ORDER BY created_at DESC";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToTicket(rs));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getAllTickets: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }

    /**
     * Gets the count of active tickets assigned to an agent.
     */
    public int getTicketCountByAgent(int agentId) {
        int count = 0;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT COUNT(*) FROM TICKET WHERE assigned_to = ? AND status NOT IN ('RESOLVED', 'CLOSED')";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, agentId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getTicketCountByAgent: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return count;
    }

    /**
     * Checks if a duplicate ticket with same title was raised by same user within 10 minutes.
     */
    public boolean isDuplicateTicket(int userId, String title) {
        boolean duplicate = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM TICKET WHERE raised_by = ? AND title = ? AND created_at > DATE_SUB(NOW(), INTERVAL 10 MINUTE)";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, userId);
            pst.setString(2, title);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                duplicate = true;
            }
        } catch (SQLException e) {
            System.out.println("ERROR in isDuplicateTicket: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return duplicate;
    }

    // Helper method to map DB row to Bean
    private TicketBean mapResultSetToTicket(ResultSet rs) throws SQLException {
        return new TicketBean(
            rs.getInt("ticket_id"),
            rs.getString("title"),
            rs.getString("description"),
            rs.getString("category"),
            rs.getString("priority"),
            rs.getString("status"),
            rs.getInt("raised_by"),
            (Integer) rs.getObject("assigned_to"),
            rs.getTimestamp("created_at"),
            rs.getTimestamp("sla_deadline"),
            rs.getTimestamp("resolved_at")
        );
    }
}
