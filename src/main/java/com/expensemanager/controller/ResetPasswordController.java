package com.expensemanager.controller;

import com.expensemanager.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/reset-password")
public class ResetPasswordController extends HttpServlet {

    private UserService userService;

    @Override
    public void init() {
        userService = new UserService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");

        if (userService.resetPassword(email, newPassword)) {
            response.sendRedirect("login.jsp?success=Password reset successfully. Please login.");
        } else {
            response.sendRedirect("reset_password.jsp?email=" + email + "&error=Failed to reset password. Email not found.");
        }
    }
}
