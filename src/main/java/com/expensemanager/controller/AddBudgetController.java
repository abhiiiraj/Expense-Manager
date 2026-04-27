package com.expensemanager.controller;

import com.expensemanager.model.Budget;
import com.expensemanager.model.User;
import com.expensemanager.service.ExpenseService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/add-budget")
public class AddBudgetController extends HttpServlet {

    private ExpenseService expenseService;

    @Override
    public void init() {
        expenseService = new ExpenseService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        
        try {
            String category = request.getParameter("category");
            double limitAmount = Double.parseDouble(request.getParameter("limitAmount"));

            Budget budget = new Budget(0, user.getId(), category, limitAmount);
            
            if (expenseService.setBudget(budget)) {
                response.sendRedirect("dashboard.jsp?success=Budget set successfully.");
            } else {
                response.sendRedirect("add_budget.jsp?error=Failed to set budget.");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("add_budget.jsp?error=Invalid budget amount.");
        }
    }
}
