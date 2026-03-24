package com.hsta.dao;

import com.hsta.model.CommentBean;
import com.hsta.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * CommentDAO handles persistence of ticket conversations.
 */
public class CommentDAO {

    /**
     * Saves a new comment to the database.
     */
    public boolean addComment(CommentBean comment) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "INSERT INTO COMMENT (ticket_id, commented_by, comment_text) VALUES (?, ?, ?)";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, comment.getTicketId());
            pst.setInt(2, comment.getCommentedBy());
            pst.setString(3, comment.getCommentText());
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in addComment: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Retrieves all comments for a specific ticket.
     */
    public List<CommentBean> getCommentsByTicket(int ticketId) {
        List<CommentBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM COMMENT WHERE ticket_id = ? ORDER BY commented_at ASC";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, ticketId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(new CommentBean(
                    rs.getInt("comment_id"),
                    rs.getInt("ticket_id"),
                    rs.getInt("commented_by"),
                    rs.getString("comment_text"),
                    rs.getTimestamp("commented_at")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getCommentsByTicket: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }
}
