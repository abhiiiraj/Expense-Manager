package com.expensemanager.controller;

import com.expensemanager.model.Expense;
import com.expensemanager.model.User;
import com.expensemanager.service.ExpenseService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/add-expense")
public class AddExpenseController extends HttpServlet {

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
            double amount = Double.parseDouble(request.getParameter("amount"));
            String category = request.getParameter("category");
            String dateStr = request.getParameter("date");
            String description = request.getParameter("description");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(dateStr);

            Expense expense = new Expense(0, user.getId(), amount, category, date, description);
            
            // Check budget limit
            boolean isExceeded = expenseService.isBudgetExceeded(user.getId(), category, amount);
            
            if (expenseService.addExpense(expense)) {
                if (isExceeded) {
                    response.sendRedirect("dashboard.jsp?warning=Expense added, but you have exceeded your budget for " + category + "!");
                } else {
                    response.sendRedirect("dashboard.jsp?success=Expense added successfully.");
                }
            } else {
                response.sendRedirect("add_expense.jsp?error=Failed to add expense.");
            }

        } catch (NumberFormatException | ParseException e) {
            e.printStackTrace();
            response.sendRedirect("add_expense.jsp?error=Invalid input formats.");
        }
    }
}
