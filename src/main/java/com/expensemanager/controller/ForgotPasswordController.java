package com.expensemanager.controller;

import com.expensemanager.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/forgot-password")
public class ForgotPasswordController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        
        // In a real application, you would generate a token and send an email here.
        // For this assignment, we will just redirect to the reset password page with the email in the session or parameter.
        // To keep it simple, we'll redirect to reset_password.jsp and pass the email as a parameter (NOT secure for prod, but ok for demo)
        
        if (email != null && !email.trim().isEmpty()) {
            response.sendRedirect("reset_password.jsp?email=" + email);
        } else {
            response.sendRedirect("forgot_password.jsp?error=Please enter a valid email.");
        }
    }
}
