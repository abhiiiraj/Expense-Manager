package com.expensemanager.service;

import com.expensemanager.dao.UserDAO;
import com.expensemanager.model.User;
import com.expensemanager.util.PasswordUtil;

public class UserService {
    
    private UserDAO userDAO;

    public UserService() {
        this.userDAO = new UserDAO();
    }

    public boolean register(String name, String email, String plainTextPassword) {
        if (userDAO.getUserByEmail(email) != null) {
            return false; // User already exists
        }
        
        String hashedPassword = PasswordUtil.hashPassword(plainTextPassword);
        User user = new User(0, name, email, hashedPassword);
        return userDAO.registerUser(user);
    }

    public User login(String email, String plainTextPassword) {
        User user = userDAO.getUserByEmail(email);
        if (user != null && PasswordUtil.checkPassword(plainTextPassword, user.getPassword())) {
            return user;
        }
        return null; // Invalid credentials
    }

    public boolean resetPassword(String email, String newPlainTextPassword) {
        User user = userDAO.getUserByEmail(email);
        if (user != null) {
            String newHashedPassword = PasswordUtil.hashPassword(newPlainTextPassword);
            return userDAO.updatePassword(email, newHashedPassword);
        }
        return false;
    }
}
