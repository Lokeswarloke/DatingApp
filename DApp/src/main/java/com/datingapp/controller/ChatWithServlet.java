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
import com.datingapp.dto.ChatMessage;
import com.datingapp.dto.UserProfile;

@WebServlet("/ChatWith")
public class ChatWithServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DaterDAO daterDAO;

    public void init() {
        daterDAO = new DaterDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String currentUser = (String) session.getAttribute("username");
        String chatWithUser = request.getParameter("chatWith");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (chatWithUser == null || chatWithUser.trim().isEmpty()) {
            response.sendRedirect("Chat");
            return;
        }

        try {
            // Get chat messages between users
            List<ChatMessage> messages = DaterDAO.getChatMessages(currentUser, chatWithUser);

            // Get profile of the user being chatted with
            UserProfile otherUserProfile = daterDAO.getUserByUsername(chatWithUser);

            // Mark messages from other user as read
            DaterDAO.markMessagesAsRead(chatWithUser, currentUser);

            request.setAttribute("messages", messages);
            request.setAttribute("otherUser", otherUserProfile);
            request.setAttribute("currentUser", currentUser);
            request.setAttribute("chatWithUser", chatWithUser);

            request.getRequestDispatcher("chatwith.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading chat: " + e.getMessage());
            request.getRequestDispatcher("chatwith.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String currentUser = (String) session.getAttribute("username");
        String chatWithUser = request.getParameter("chatWith");
        String messageText = request.getParameter("messageText");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (chatWithUser == null || messageText == null || messageText.trim().isEmpty()) {
            response.sendRedirect("ChatWith?chatWith=" + chatWithUser);
            return;
        }

        try {
            // Send the message
            boolean success = DaterDAO.sendMessage(currentUser, chatWithUser, messageText.trim());

            if (success) {
                request.setAttribute("successMessage", "Message sent successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to send message. Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error sending message: " + e.getMessage());
        }

        // Redirect back to chat with the same user
        response.sendRedirect("ChatWith?chatWith=" + chatWithUser);
    }
}