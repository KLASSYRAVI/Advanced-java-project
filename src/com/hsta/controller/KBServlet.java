package com.hsta.controller;

import com.hsta.model.KnowledgeBaseBean;
import com.hsta.service.KnowledgeBaseService;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * KBServlet handles Knowledge Base article operations.
 */
@WebServlet("/KBServlet")
public class KBServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private KnowledgeBaseService kbService = new KnowledgeBaseService();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String keyword = request.getParameter("keyword");

        if ("search".equals(action)) {
            List<KnowledgeBaseBean> results;
            if (keyword != null && !keyword.isEmpty()) {
                results = kbService.searchArticles(keyword);
            } else {
                results = kbService.getAllArticles();
            }
            request.setAttribute("articles", results);
            request.getRequestDispatcher("knowledge/search.jsp").forward(request, response);
        } else if ("form".equals(action)) {
            request.getRequestDispatcher("knowledge/addArticle.jsp").forward(request, response);
        } else if ("list".equals(action)) {
            request.setAttribute("articles", kbService.getAllArticles());
            request.getRequestDispatcher("knowledge/search.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        int userId = (int) session.getAttribute("userId");

        if ("add".equals(action)) {
            KnowledgeBaseBean article = new KnowledgeBaseBean();
            article.setTitle(request.getParameter("title"));
            article.setContent(request.getParameter("content"));
            article.setCategory(request.getParameter("category"));
            article.setCreatedBy(userId);
            
            kbService.addArticle(article);
            response.sendRedirect("KBServlet?action=list");
        } else if ("delete".equals(action)) {
            int articleId = Integer.parseInt(request.getParameter("id"));
            kbService.deleteArticle(articleId);
            response.sendRedirect("KBServlet?action=list");
        }
    }
}
