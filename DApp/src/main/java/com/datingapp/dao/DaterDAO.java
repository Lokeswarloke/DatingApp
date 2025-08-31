package com.datingapp.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.datingapp.dto.Dater;
import com.datingapp.dto.UserProfile;
import com.datingapp.util.*;
import com.datingapp.dto.ChatMessage;
import com.datingapp.dto.ChatConversation;

public class DaterDAO {
    public static List<Dater> loggedinDater = new ArrayList<Dater>();
    
    public static boolean insert(Dater d) {
        String iqry = "insert into users(username,fullname,phone,email,age,gender,password) values(?,?,?,?,?,?,?)";

        try(Connection con = DBConnection.giveConnection();
                PreparedStatement pstmt = con.prepareStatement(iqry)) {
            pstmt.setString(1, d.getUsername());
            pstmt.setString(2, d.getFullname());
            pstmt.setLong(3, d.getPhone());
            pstmt.setString(4, d.getEmail());
            pstmt.setInt(5, d.getAge());
            pstmt.setString(6, d.getGender());
            pstmt.setString(7, d.getPassword());
            int a = pstmt.executeUpdate();
            if(a > 0) {
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static boolean login(String username, String password) {
        String sqry = "select * from users where username='" + username + "' and password='" + password + "'";
        
        try(Connection con = DBConnection.giveConnection();
            PreparedStatement pstmt = con.prepareStatement(sqry)) {
            ResultSet rs = pstmt.executeQuery();
            if(rs.next()) {
                Dater dater1 = new Dater();
                dater1.setUsername(rs.getString(1));
                dater1.setFullname(rs.getString(2));
                dater1.setPhone(rs.getLong(3));
                dater1.setEmail(rs.getString(4));
                dater1.setAge(rs.getInt(5));
                dater1.setGender(rs.getString(6));
                dater1.setPassword(rs.getString(7));
                loggedinDater.add(dater1);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static boolean updateProfile(String username, String bio, String hobbies, String job, String location) {
        String updateQuery = "UPDATE user_profiles SET bio = ?, hobbies = ?, job = ?, location = ? WHERE username = ?";
        String insertQuery = "INSERT INTO user_profiles(username, bio, hobbies, job, location) VALUES(?, ?, ?, ?, ?)";
        
        Connection con = null;
        try {
            con = DBConnection.giveConnection();
            if (con == null) {
                System.err.println("Failed to get database connection");
                return false;
            }
            
            try (PreparedStatement updateStmt = con.prepareStatement(updateQuery)) {
                updateStmt.setString(1, bio);
                updateStmt.setString(2, hobbies);
                updateStmt.setString(3, job);
                updateStmt.setString(4, location);
                updateStmt.setString(5, username);
                
                int rowsUpdated = updateStmt.executeUpdate();
                
                if (rowsUpdated > 0) {
                    return true;
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            
            try (PreparedStatement insertStmt = con.prepareStatement(insertQuery)) {
                insertStmt.setString(1, username);
                insertStmt.setString(2, bio);
                insertStmt.setString(3, hobbies);
                insertStmt.setString(4, job);
                insertStmt.setString(5, location);
                
                int rowsInserted = insertStmt.executeUpdate();
                
                if (rowsInserted > 0) {
                    return true;
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException e) {
                    System.err.println("Error closing connection: " + e.getMessage());
                }
            }
        }
        
        return false;
    }
    
    public static List<UserProfile> getUsers(String excludeUsername) {
        List<UserProfile> ulist = new ArrayList<UserProfile>();
        String allusers = "SELECT U.USERNAME, U.FULLNAME, U.AGE, U.GENDER, UP.BIO, UP.HOBBIES, UP.JOB, UP.LOCATION " +
                         "FROM USERS U LEFT OUTER JOIN USER_PROFILES UP " +
                         "ON U.USERNAME = UP.USERNAME " +
                         "WHERE U.USERNAME != ? " +
                         "ORDER BY U.FULLNAME";

        try (Connection con = DBConnection.giveConnection();
             PreparedStatement pstmt = con.prepareStatement(allusers)) {
            
            pstmt.setString(1, excludeUsername);
            
            ResultSet rs = pstmt.executeQuery();
            while(rs.next()) {
                UserProfile user = new UserProfile();
                user.setUsername(rs.getString(1));
                user.setFullName(rs.getString(2));
                user.setAge(rs.getInt(3));
                user.setGender(rs.getString(4));
                user.setBio(rs.getString(5));
                user.setHobbies(rs.getString(6));
                user.setJob(rs.getString(7));
                user.setLocation(rs.getString(8));

                ulist.add(user);
            }
            
            System.out.println("Retrieved " + ulist.size() + " users (excluding " + excludeUsername + ")");

        } catch (SQLException e) {
            System.err.println("ERROR in getUsers method: " + e.getMessage());
            e.printStackTrace();
        }
        return ulist;
    }
    
    // FIXED: Corrected getUserByUsername method
    public UserProfile getUserByUsername(String username) {
        UserProfile user = null;
        String query = "SELECT U.USERNAME, U.FULLNAME, U.PHONE, U.EMAIL, U.AGE, U.GENDER, " +
                      "UP.BIO, UP.HOBBIES, UP.JOB, UP.LOCATION " +
                      "FROM USERS U LEFT OUTER JOIN USER_PROFILES UP " +
                      "ON U.USERNAME = UP.USERNAME " +
                      "WHERE U.USERNAME = ?";
        
        try (Connection conn = DBConnection.giveConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                user = new UserProfile();
                user.setUsername(rs.getString("USERNAME"));
                user.setFullName(rs.getString("FULLNAME"));
                user.setEmail(rs.getString("EMAIL"));
                user.setAge(rs.getInt("AGE"));
                user.setGender(rs.getString("GENDER"));
                user.setBio(rs.getString("BIO"));
                user.setHobbies(rs.getString("HOBBIES"));
                user.setJob(rs.getString("JOB"));
                user.setLocation(rs.getString("LOCATION"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return user;
    }
    
    public static boolean sendMessage(String senderUsername, String receiverUsername, String messageText) {
        String insertMessageQuery = "INSERT INTO chat_messages (sender_username, receiver_username, message_text) VALUES (?, ?, ?)";
        
        // Always store usernames in alphabetical order to ensure uniqueness
        String user1 = senderUsername.compareTo(receiverUsername) <= 0 ? senderUsername : receiverUsername;
        String user2 = senderUsername.compareTo(receiverUsername) <= 0 ? receiverUsername : senderUsername;
        
        String updateConversationQuery = "INSERT INTO chat_conversations (user1_username, user2_username, last_message_id, last_activity) " +
                                       "VALUES (?, ?, LAST_INSERT_ID(), NOW()) " +
                                       "ON DUPLICATE KEY UPDATE last_message_id = LAST_INSERT_ID(), last_activity = NOW()";
        
        Connection conn = null;
        try {
            conn = DBConnection.giveConnection();
            conn.setAutoCommit(false);
            
            // Insert message
            try (PreparedStatement pstmt = conn.prepareStatement(insertMessageQuery)) {
                pstmt.setString(1, senderUsername);
                pstmt.setString(2, receiverUsername);
                pstmt.setString(3, messageText);
                pstmt.executeUpdate();
            }
            
            // Update conversation (using ordered usernames)
            try (PreparedStatement pstmt = conn.prepareStatement(updateConversationQuery)) {
                pstmt.setString(1, user1);
                pstmt.setString(2, user2);
                pstmt.executeUpdate();
            }
            
            conn.commit();
            return true;
            
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public static List<ChatMessage> getChatMessages(String user1, String user2) {
        List<ChatMessage> messages = new ArrayList<>();
        String query = "SELECT * FROM chat_messages WHERE " +
                      "(sender_username = ? AND receiver_username = ?) OR " +
                      "(sender_username = ? AND receiver_username = ?) " +
                      "ORDER BY timestamp ASC";
        
        try (Connection conn = DBConnection.giveConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, user1);
            pstmt.setString(2, user2);
            pstmt.setString(3, user2);
            pstmt.setString(4, user1);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                ChatMessage message = new ChatMessage();
                message.setId(rs.getInt("id"));
                message.setSenderUsername(rs.getString("sender_username"));
                message.setReceiverUsername(rs.getString("receiver_username"));
                message.setMessageText(rs.getString("message_text"));
                message.setTimestamp(rs.getTimestamp("timestamp"));
                message.setRead(rs.getBoolean("is_read"));
                messages.add(message);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return messages;
    }

    public static List<ChatConversation> getUserConversations(String username) {
        List<ChatConversation> conversations = new ArrayList<>();
        String query = "SELECT c.*, u1.fullname as user1_fullname, u2.fullname as user2_fullname, " +
                      "cm.message_text as last_message, cm.timestamp as last_message_time " +
                      "FROM chat_conversations c " +
                      "LEFT JOIN users u1 ON c.user1_username = u1.username " +
                      "LEFT JOIN users u2 ON c.user2_username = u2.username " +
                      "LEFT JOIN chat_messages cm ON c.last_message_id = cm.id " +
                      "WHERE c.user1_username = ? OR c.user2_username = ? " +
                      "ORDER BY c.last_activity DESC";
        
        try (Connection conn = DBConnection.giveConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, username);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                ChatConversation conversation = new ChatConversation();
                conversation.setId(rs.getInt("id"));
                conversation.setUser1Username(rs.getString("user1_username"));
                conversation.setUser2Username(rs.getString("user2_username"));
                conversation.setUser1FullName(rs.getString("user1_fullname"));
                conversation.setUser2FullName(rs.getString("user2_fullname"));
                conversation.setLastMessage(rs.getString("last_message"));
                conversation.setLastActivity(rs.getTimestamp("last_activity"));
                conversation.setLastMessageTime(rs.getTimestamp("last_message_time"));
                
                // Determine the other user (not the current user)
                if (username.equals(conversation.getUser1Username())) {
                    conversation.setOtherUsername(conversation.getUser2Username());
                    conversation.setOtherFullName(conversation.getUser2FullName());
                } else {
                    conversation.setOtherUsername(conversation.getUser1Username());
                    conversation.setOtherFullName(conversation.getUser1FullName());
                }
                
                conversations.add(conversation);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return conversations;
    }

    public static boolean markMessagesAsRead(String senderUsername, String receiverUsername) {
        String query = "UPDATE chat_messages SET is_read = TRUE WHERE sender_username = ? AND receiver_username = ? AND is_read = FALSE";
        
        try (Connection conn = DBConnection.giveConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, senderUsername);
            pstmt.setString(2, receiverUsername);
            
            pstmt.executeUpdate();
            return true;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static int getUnreadMessageCount(String username) {
        String query = "SELECT COUNT(*) FROM chat_messages WHERE receiver_username = ? AND is_read = FALSE";
        
        try (Connection conn = DBConnection.giveConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, username);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
 // Add these methods to your DaterDAO class

    public static List<UserProfile> getFilteredUsers(String excludeUsername, String gender, 
                                                    Integer minAge, Integer maxAge, String location) {
        List<UserProfile> ulist = new ArrayList<UserProfile>();
        StringBuilder query = new StringBuilder();
        
        query.append("SELECT U.USERNAME, U.FULLNAME, U.AGE, U.GENDER, UP.BIO, UP.HOBBIES, UP.JOB, UP.LOCATION ");
        query.append("FROM USERS U LEFT OUTER JOIN USER_PROFILES UP ");
        query.append("ON U.USERNAME = UP.USERNAME ");
        query.append("WHERE U.USERNAME != ? ");
        
        // Build dynamic WHERE clause
        List<Object> parameters = new ArrayList<>();
        parameters.add(excludeUsername);
        
        // Gender filter
        if (gender != null && !gender.trim().isEmpty()) {
            query.append("AND UPPER(U.GENDER) = UPPER(?) ");
            parameters.add(gender);
        }
        
        // Age range filter
        if (minAge != null) {
            query.append("AND U.AGE >= ? ");
            parameters.add(minAge);
        }
        
        if (maxAge != null) {
            query.append("AND U.AGE <= ? ");
            parameters.add(maxAge);
        }
        
        // Location filter (partial match)
        if (location != null && !location.trim().isEmpty()) {
            query.append("AND UPPER(UP.LOCATION) LIKE UPPER(?) ");
            parameters.add("%" + location.replace(" ", "_") + "%");
        }
        
        query.append("ORDER BY U.FULLNAME");
        
        try (Connection con = DBConnection.giveConnection();
             PreparedStatement pstmt = con.prepareStatement(query.toString())) {
            
            // Set parameters
            for (int i = 0; i < parameters.size(); i++) {
                Object param = parameters.get(i);
                if (param instanceof String) {
                    pstmt.setString(i + 1, (String) param);
                } else if (param instanceof Integer) {
                    pstmt.setInt(i + 1, (Integer) param);
                }
            }
            
            System.out.println("Executing filter query: " + query.toString());
            System.out.println("Parameters: " + parameters.toString());
            
            ResultSet rs = pstmt.executeQuery();
            while(rs.next()) {
                UserProfile user = new UserProfile();
                user.setUsername(rs.getString(1));
                user.setFullName(rs.getString(2));
                user.setAge(rs.getInt(3));
                user.setGender(rs.getString(4));
                user.setBio(rs.getString(5));
                user.setHobbies(rs.getString(6));
                user.setJob(rs.getString(7));
                user.setLocation(rs.getString(8));
                
                ulist.add(user);
            }
            
            System.out.println("Retrieved " + ulist.size() + " filtered users (excluding " + excludeUsername + ")");
            
        } catch (SQLException e) {
            System.err.println("ERROR in getFilteredUsers method: " + e.getMessage());
            e.printStackTrace();
        }
        
        return ulist;
    }

    // Optional: Method to get unique locations for autocomplete suggestions
    public static List<String> getUniqueLocations() {
        List<String> locations = new ArrayList<>();
        String query = "SELECT DISTINCT LOCATION FROM USER_PROFILES WHERE LOCATION IS NOT NULL AND LOCATION != '' ORDER BY LOCATION";
        
        try (Connection con = DBConnection.giveConnection();
             PreparedStatement pstmt = con.prepareStatement(query);
             ResultSet rs = pstmt.executeQuery()) {
            
            while(rs.next()) {
                String location = rs.getString("LOCATION");
                if (location != null && !location.trim().isEmpty()) {
                    locations.add(location.replace("_", " "));
                }
            }
            
            System.out.println("Retrieved " + locations.size() + " unique locations");
            
        } catch (SQLException e) {
            System.err.println("ERROR in getUniqueLocations method: " + e.getMessage());
            e.printStackTrace();
        }
        
        return locations;
    }
    
    
}