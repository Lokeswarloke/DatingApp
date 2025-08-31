package com.datingapp.controller;

import java.util.List;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.datingapp.dao.DaterDAO;
import com.datingapp.dto.UserProfile;
import jakarta.servlet.RequestDispatcher;

@WebServlet("/Home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    UserProfile user;
    
    @Override
    public void init() throws ServletException {
        user = new UserProfile();
    }
    
    public HomeServlet() {
        super();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            String username = (String) session.getAttribute("username");
            
            if (username != null) {
                // User is logged in, proceed to show home page
                System.out.println("User logged in: " + username);
                
                try {
                    // Get filter parameters
                    String filterAge = request.getParameter("filterAge");
                    String filterGender = request.getParameter("filterGender");
                    String filterLocation = request.getParameter("filterLocation");
                    
                    // Parse age range
                    Integer minAge = null;
                    Integer maxAge = null;
                    
                    if (filterAge != null && !filterAge.trim().isEmpty()) {
                        String[] ageRange = filterAge.split("-");
                        if (ageRange.length == 2) {
                            try {
                                minAge = Integer.parseInt(ageRange[0]);
                                maxAge = Integer.parseInt(ageRange[1]);
                            } catch (NumberFormatException e) {
                                System.err.println("Invalid age range format: " + filterAge);
                            }
                        }
                    }
                    
                    // Get filtered users
                    List<UserProfile> userlist;
                    if (hasFilters(filterAge, filterGender, filterLocation)) {
                        userlist = DaterDAO.getFilteredUsers(username, filterGender, minAge, maxAge, filterLocation);
                        System.out.println("Applied filters - Age: " + filterAge + 
                                         ", Gender: " + filterGender + 
                                         ", Location: " + filterLocation);
                    } else {
                        userlist = DaterDAO.getUsers(username);
                    }
                    
                    System.out.println("Retrieved user list (excluding " + username + "): " + userlist.size() + " users");
                    
                    // Set attributes for JSP
                    request.setAttribute("allusers", userlist);
                    request.setAttribute("loggedInUser", username);
                    
                    // Preserve filter values
                    request.setAttribute("filterAge", filterAge);
                    request.setAttribute("filterGender", filterGender);
                    request.setAttribute("filterLocation", filterLocation);
                    
                    // Check for success message from profile update
                    String success = request.getParameter("success");
                    if ("true".equals(success)) {
                        request.setAttribute("successMessage", "Profile updated successfully!");
                    }
                    
                    RequestDispatcher rd = request.getRequestDispatcher("Home.jsp");
                    rd.forward(request, response);
                    
                } catch (Exception e) {
                    System.err.println("ERROR in HomeServlet: " + e.getMessage());
                    e.printStackTrace();
                    response.sendRedirect("Login.jsp?error=database");
                }
                
            } else {
                System.out.println("No username in session, redirecting to login");
                response.sendRedirect("Login.jsp");
            }
        } else {
            System.out.println("No session found, redirecting to login");
            response.sendRedirect("Login.jsp");
        }
    }
    
    // Handle POST requests by redirecting to GET
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    private boolean hasFilters(String age, String gender, String location) {
        return (age != null && !age.trim().isEmpty()) ||
               (gender != null && !gender.trim().isEmpty()) ||
               (location != null && !location.trim().isEmpty());
    }
}