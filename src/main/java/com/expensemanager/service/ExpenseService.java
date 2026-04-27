package com.expensemanager.service;

import com.expensemanager.dao.BudgetDAO;
import com.expensemanager.dao.ExpenseDAO;
import com.expensemanager.model.Budget;
import com.expensemanager.model.Expense;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ExpenseService {
    
    private ExpenseDAO expenseDAO;
    private BudgetDAO budgetDAO;

    public ExpenseService() {
        this.expenseDAO = new ExpenseDAO();
        this.budgetDAO = new BudgetDAO();
    }

    public boolean addExpense(Expense expense) {
        return expenseDAO.addExpense(expense);
    }

    public List<Expense> getUserExpenses(int userId) {
        return expenseDAO.getExpensesByUserId(userId);
    }

    public boolean setBudget(Budget budget) {
        return budgetDAO.setOrUpdateBudget(budget);
    }

    public List<Budget> getUserBudgets(int userId) {
        return budgetDAO.getBudgetsByUserId(userId);
    }

    // Helper method to get the current total expense for a specific category
    public double getTotalExpenseByCategory(int userId, String category) {
        List<Expense> expenses = expenseDAO.getExpensesByUserId(userId);
        return expenses.stream()
                .filter(e -> e.getCategory().equalsIgnoreCase(category))
                .mapToDouble(Expense::getAmount)
                .sum();
    }

    // Determine if an expense will exceed the budget
    public boolean isBudgetExceeded(int userId, String category, double newExpenseAmount) {
        Budget budget = budgetDAO.getBudgetByCategory(userId, category);
        if (budget == null) {
            return false; // No budget set
        }
        
        double currentTotal = getTotalExpenseByCategory(userId, category);
        return (currentTotal + newExpenseAmount) > budget.getLimitAmount();
    }
    
    // Get summary of expenses and budgets
    public Map<String, Double[]> getBudgetSummary(int userId) {
        Map<String, Double[]> summary = new HashMap<>(); // Category -> [Limit, Spent]
        List<Budget> budgets = budgetDAO.getBudgetsByUserId(userId);
        
        for (Budget b : budgets) {
            double spent = getTotalExpenseByCategory(userId, b.getCategory());
            summary.put(b.getCategory(), new Double[]{b.getLimitAmount(), spent});
        }
        
        return summary;
    }
}
