package com.datingapp.controller;

import java.io.IOException;
import com.datingapp.dao.DaterDAO;
import com.datingapp.dto.Dater;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ProfileServlet() {
        super();
    }

    Dater d;

    @Override
    public void init() throws ServletException {
        d = new Dater();
    }

    private String replaceSpacesWithUnderscores(String input) {
        if (input == null) {
            return null;
        }
        return input.trim().replaceAll("\\s+", "_");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Don't create new session, just get existing one
        HttpSession session = request.getSession(false);

        if (session != null) {
            String username = (String) session.getAttribute("username");

            if (username != null) {
                try {
                    String bio = request.getParameter("bio");
                    String hobbies = request.getParameter("hobbies");
                    String job = request.getParameter("job");
                    String location = request.getParameter("location");

                    System.out.println("=== RECEIVED PARAMETERS ===");
                    System.out.println("Username: " + username);
                    System.out.println("Bio (raw): " + bio);
                    System.out.println("Hobbies (raw): " + hobbies);
                    System.out.println("Job (raw): " + job);
                    System.out.println("Location (raw): " + location);

                    // Validate required fields
                    if (bio == null || bio.trim().isEmpty() ||
                        hobbies == null || hobbies.trim().isEmpty() ||
                        job == null || job.trim().isEmpty() ||
                        location == null || location.trim().isEmpty()) {

                        System.out.println("ERROR: One or more required fields are empty");
                        response.sendRedirect("Profile.jsp?error=true");
                        return;
                    }

                    // Process the input
                    bio = replaceSpacesWithUnderscores(bio);
                    hobbies = replaceSpacesWithUnderscores(hobbies);
                    job = replaceSpacesWithUnderscores(job);
                    location = replaceSpacesWithUnderscores(location);

                    System.out.println("Calling DAO updateProfile method...");
                    boolean isUpdated = DaterDAO.updateProfile(username, bio, hobbies, job, location);

                    if (isUpdated) {
                        System.out.println("Profile updated successfully for user: " + username);
                        // Redirect to Home servlet instead of Home.jsp directly
                        response.sendRedirect("Home?success=true");
                    } else {
                        System.out.println("Failed to update profile for user: " + username);
                        response.sendRedirect("Profile.jsp?error=true");
                    }

                } catch (Exception e) {
                    System.err.println("ERROR in ProfileServlet: " + e.getMessage());
                    e.printStackTrace();
                    response.sendRedirect("Profile.jsp?error=true");
                }

            } else {
                System.out.println("No username found in session, redirecting to login");
                response.sendRedirect("Login.jsp");
            }
        } else {
            System.out.println("No session found, redirecting to login");
            response.sendRedirect("Login.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Don't create new session, just get existing one
        HttpSession session = request.getSession(false);

        if (session != null) {
            String username = (String) session.getAttribute("username");

            if (username != null) {
                // Set the username as request attribute for the profile page
                request.setAttribute("loggedInUser", username);
                
                System.out.println("Forwarding to Profile.jsp for user: " + username);
                // Forward to Profile.jsp, not Home servlet
                request.getRequestDispatcher("Profile.jsp").forward(request, response);
            } else {
                System.out.println("No username in session, redirecting to login");
                response.sendRedirect("Login.jsp");
            }
        } else {
            System.out.println("No session found, redirecting to login");
            response.sendRedirect("Login.jsp");
        }
    }
}