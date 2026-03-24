package com.hsta.dao;

import com.hsta.model.SLAPolicyBean;
import com.hsta.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * SLAPolicyDAO handles configuration for SLA metrics.
 */
public class SLAPolicyDAO {

    /**
     * Fetches technical metrics for a specific priority (e.g. CRITICAL).
     */
    public SLAPolicyBean getSLAByPriority(String priority) {
        SLAPolicyBean policy = null;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM sla_config WHERE priority_level = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, priority);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                policy = new SLAPolicyBean(
                    rs.getInt("config_id"),
                    rs.getString("priority_level"),
                    rs.getInt("response_time"),
                    rs.getInt("resolution_time")
                );
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getSLAByPriority: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return policy;
    }

    /**
     * Updates SLA hours for a priority level.
     */
    public boolean updateSLAPolicy(SLAPolicyBean policy) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "UPDATE sla_config SET response_time = ?, resolution_time = ? WHERE priority_level = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, policy.getResponseTimeHours());
            pst.setInt(2, policy.getResolutionTimeHours());
            pst.setString(3, policy.getPriority());
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in updateSLAPolicy: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Lists all configurable SLA policies.
     */
    public List<SLAPolicyBean> getAllPolicies() {
        List<SLAPolicyBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM sla_config";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(new SLAPolicyBean(
                    rs.getInt("config_id"),
                    rs.getString("priority_level"),
                    rs.getInt("response_time"),
                    rs.getInt("resolution_time")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getAllPolicies: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }
}
