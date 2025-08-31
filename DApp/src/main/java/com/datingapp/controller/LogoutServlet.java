package com.datingapp.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class LogoutServlet
 * Handles user logout by invalidating the session and redirecting to login page
 */
@WebServlet("/Logout")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    /**
     * Default constructor
     */
    public LogoutServlet() {
        super();
    }

    /**
     * Handles GET requests for logout
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        handleLogout(request, response);
    }

    /**
     * Handles POST requests for logout
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        handleLogout(request, response);
    }
    
    /**
     * Common method to handle logout logic for both GET and POST requests
     */
    private void handleLogout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Get the current session, don't create a new one if it doesn't exist
            HttpSession session = request.getSession(false);
            
            if (session != null) {
                // Optional: Get user info before invalidating (for logging purposes)
                String username = (String) session.getAttribute("username");
                
                // Log the logout action (optional)
                if (username != null) {
                    System.out.println("User " + username + " logged out successfully");
                }
                
                // Remove all session attributes (optional step, invalidate does this anyway)
                session.removeAttribute("username");
                session.removeAttribute("userId");
                session.removeAttribute("userEmail");
                // Add any other session attributes you want to explicitly remove
                
                // Invalidate the session
                session.invalidate();
                
                // Optional: Set response headers to prevent caching
                response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                response.setHeader("Pragma", "no-cache");
                response.setDateHeader("Expires", 0);
                
                // Redirect to index page with success message
                response.sendRedirect("index.jsp?logout=success");
                
            } else {
                // No active session found
                System.out.println("Logout attempted with no active session");
                
                // Still redirect to index page
                response.sendRedirect("index.jsp?logout=nosession");
            }
            
        } catch (Exception e) {
            // Handle any exceptions during logout
            System.err.println("Error during logout: " + e.getMessage());
            e.printStackTrace();
            
            // Send error response
            out.println("<html><head><title>Logout Error</title></head>");
            out.println("<body><h2>An error occurred during logout</h2>");
            out.println("<p>Please close your browser and try again.</p>");
            out.println("<a href='index.jsp'>Return to Home</a>");
            out.println("</body></html>");
            
        } finally {
            if (out != null) {
                out.close();
            }
        }
    }
}