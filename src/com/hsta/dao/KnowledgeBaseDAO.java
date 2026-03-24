package com.hsta.dao;

import com.hsta.model.KnowledgeBaseBean;
import com.hsta.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * KnowledgeBaseDAO handles storage of FAQ articles.
 */
public class KnowledgeBaseDAO {

    /**
     * Adds a new troubleshooting article.
     */
    public boolean addArticle(KnowledgeBaseBean article) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "INSERT INTO KNOWLEDGE_BASE (title, content, category, created_by) VALUES (?, ?, ?, ?)";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, article.getTitle());
            pst.setString(2, article.getContent());
            pst.setString(3, article.getCategory());
            pst.setInt(4, article.getCreatedBy());
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in addArticle: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }

    /**
     * Searches articles by title or content keywords.
     */
    public List<KnowledgeBaseBean> searchArticles(String keyword) {
        List<KnowledgeBaseBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM KNOWLEDGE_BASE WHERE title LIKE ? OR content LIKE ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setString(1, "%" + keyword + "%");
            pst.setString(2, "%" + keyword + "%");
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(new KnowledgeBaseBean(
                    rs.getInt("article_id"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("category"),
                    rs.getInt("created_by"),
                    rs.getTimestamp("created_at")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in searchArticles: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }

    /**
     * Fetches all available articles.
     */
    public List<KnowledgeBaseBean> getAllArticles() {
        List<KnowledgeBaseBean> list = new ArrayList<>();
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "SELECT * FROM KNOWLEDGE_BASE ORDER BY created_at DESC";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(new KnowledgeBaseBean(
                    rs.getInt("article_id"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("category"),
                    rs.getInt("created_by"),
                    rs.getTimestamp("created_at")
                ));
            }
        } catch (SQLException e) {
            System.out.println("ERROR in getAllArticles: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return list;
    }

    /**
     * Removes an article from the knowledge base.
     */
    public boolean deleteArticle(int articleId) {
        boolean success = false;
        Connection conn = DBConnection.getInstance().getConnection();
        String sql = "DELETE FROM KNOWLEDGE_BASE WHERE article_id = ?";
        
        try (PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, articleId);
            int rows = pst.executeUpdate();
            success = (rows > 0);
        } catch (SQLException e) {
            System.out.println("ERROR in deleteArticle: " + e.getMessage());
        } finally {
            DBConnection.getInstance().closeConnection(conn);
        }
        return success;
    }
}
