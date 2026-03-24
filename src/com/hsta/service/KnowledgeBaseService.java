package com.hsta.service;

import com.hsta.dao.KnowledgeBaseDAO;
import com.hsta.model.KnowledgeBaseBean;
import java.util.List;

/**
 * KnowledgeBaseService handles FAQ management logic.
 */
public class KnowledgeBaseService {
    private KnowledgeBaseDAO kbDAO = new KnowledgeBaseDAO();

    public boolean addArticle(KnowledgeBaseBean article) {
        return kbDAO.addArticle(article);
    }

    public List<KnowledgeBaseBean> searchArticles(String keyword) {
        return kbDAO.searchArticles(keyword);
    }

    public List<KnowledgeBaseBean> getAllArticles() {
        return kbDAO.getAllArticles();
    }

    public boolean deleteArticle(int articleId) {
        return kbDAO.deleteArticle(articleId);
    }
}
