package com.datingapp.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.datingapp.dao.*;
import com.datingapp.dto.Dater;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    Dater d;
    
    public LoginServlet() {
        super();
    }
    
    @Override
    public void init() throws ServletException {
        d = new Dater();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        System.out.println("Login attempt for username: " + username);
        
        try {
            boolean isValid = DaterDAO.login(username, password);
            
            if (isValid) {
                // Create session and set attributes
                HttpSession session = request.getSession(true); // Create new session
                session.setAttribute("username", username);
                session.setMaxInactiveInterval(30 * 60); // 30 minutes timeout
                
                System.out.println("Login successful for user: " + username);
                System.out.println("Session created with ID: " + session.getId());
                
                // Redirect to Home servlet
                response.sendRedirect("Home");
            } else {
                System.out.println("Invalid credentials for user: " + username);
                out.print("<h1>Invalid Credentials!!</h1>");
                out.print("<br><a href='Login.jsp'>Try Again</a>");
            }
        } catch (Exception e) {
            System.err.println("ERROR in LoginServlet: " + e.getMessage());
            e.printStackTrace();
            out.print("<h1>Login Error! Please try again.</h1>");
            out.print("<br><a href='Login.jsp'>Try Again</a>");
        } finally {
            out.close();
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // If someone accesses login via GET, just show the login page
        response.sendRedirect("Login.jsp");
    }
}