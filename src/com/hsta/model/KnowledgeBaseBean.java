package com.hsta.model;

import java.io.Serializable;
import java.util.Date;

/**
 * KnowledgeBaseBean stores articles/FAQ for self-help.
 */
public class KnowledgeBaseBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private int articleId; // Unique ID for the FAQ article
    private String title; // Subject of the article
    private String content; // Troubleshooting details
    private String category; // Hardware, Software, etc.
    private int createdBy; // Agent/Admin ID who wrote it
    private Date createdAt; // Creation timestamp

    // No-arg constructor
    public KnowledgeBaseBean() {}

    // All-arg constructor
    public KnowledgeBaseBean(int articleId, String title, String content, String category, int createdBy, Date createdAt) {
        this.articleId = articleId;
        this.title = title;
        this.content = content;
        this.category = category;
        this.createdBy = createdBy;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getArticleId() { return articleId; } // Retrieves article ID
    public void setArticleId(int articleId) { this.articleId = articleId; } // Sets article ID

    public String getTitle() { return title; } // Retrieves article title
    public void setTitle(String title) { this.title = title; } // Sets article title

    public String getContent() { return content; } // Retrieves troubleshooting steps
    public void setContent(String content) { this.content = content; } // Sets troubleshooting steps

    public String getCategory() { return category; } // Retrieves category
    public void setCategory(String category) { this.category = category; } // Sets category

    public int getCreatedBy() { return createdBy; } // Retrieves creator's ID
    public void setCreatedBy(int createdBy) { this.createdBy = createdBy; } // Sets creator's ID

    public Date getCreatedAt() { return createdAt; } // Retrieves creation date
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; } // Sets creation date

    @Override
    public String toString() {
        return "KnowledgeBaseBean [title=" + title + ", category=" + category + "]";
    }
}
