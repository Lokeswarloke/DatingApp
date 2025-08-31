package com.datingapp.controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.datingapp.dao.DaterDAO;
import com.datingapp.dto.ChatConversation;

@WebServlet("/Chat")
public class ChatServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String currentUser = (String) session.getAttribute("username");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Get all conversations for the current user
            List<ChatConversation> conversations = DaterDAO.getUserConversations(currentUser);

            // Get unread message count
            int unreadCount = DaterDAO.getUnreadMessageCount(currentUser);

            request.setAttribute("conversations", conversations);
            request.setAttribute("unreadCount", unreadCount);
            request.setAttribute("currentUser", currentUser);

            request.getRequestDispatcher("chat.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading chat conversations: " + e.getMessage());
            request.getRequestDispatcher("chat.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}