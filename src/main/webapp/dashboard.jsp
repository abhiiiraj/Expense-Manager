<%@ page import="com.expensemanager.model.User" %>
<%@ page import="com.expensemanager.model.Expense" %>
<%@ page import="com.expensemanager.service.ExpenseService" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    ExpenseService expenseService = new ExpenseService();
    List<Expense> expenses = expenseService.getUserExpenses(user.getId());
    Map<String, Double[]> budgetSummary = expenseService.getBudgetSummary(user.getId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Expense Manager</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <div class="navbar">
        <h1>Expense Manager</h1>
        <div>
            <span>Welcome, <%= user.getName() %>!</span>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="logout" class="logout">Logout</a>
        </div>
    </div>

    <div class="container">
        <% 
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            String warning = request.getParameter("warning");
            if (error != null) { 
        %>
            <div class="alert error"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="alert success"><%= success %></div>
        <% } else if (warning != null) { %>
            <div class="alert warning"><%= warning %></div>
        <% } %>

        <div class="dashboard-grid">
            <!-- Left Column: Budgets -->
            <div>
                <div class="card">
                    <h3>Budget Summary
                        <a href="add_budget.jsp" class="btn btn-secondary" style="float: right; padding: 5px 10px; width: auto; font-size: 14px;">Set Budget</a>
                    </h3>
                    
                    <% if (budgetSummary.isEmpty()) { %>
                        <p>No budgets set yet.</p>
                    <% } else { 
                        for (Map.Entry<String, Double[]> entry : budgetSummary.entrySet()) {
                            String category = entry.getKey();
                            double limit = entry.getValue()[0];
                            double spent = entry.getValue()[1];
                            double percent = (spent / limit) * 100;
                            if (percent > 100) percent = 100;
                            boolean exceeded = spent > limit;
                    %>
                        <div class="budget-item">
                            <div style="flex-grow: 1;">
                                <strong><%= category %></strong>
                                <span style="float: right;">$<%= String.format("%.2f", spent) %> / $<%= String.format("%.2f", limit) %></span>
                                <div class="progress-bar-container">
                                    <div class="progress-bar <%= exceeded ? "exceeded" : "" %>" style="width: <%= percent %>%;"></div>
                                </div>
                            </div>
                        </div>
                    <%  } 
                       } %>
                </div>
            </div>

            <!-- Right Column: Recent Expenses -->
            <div>
                <div class="card">
                    <h3>Recent Expenses</h3>
                    <% if (expenses.isEmpty()) { %>
                        <p>No expenses recorded yet. Start by adding one!</p>
                    <% } else { %>
                        <table>
                            <thead>
                                <tr>
                                    <th>Date</th>
                                    <th>Category</th>
                                    <th>Description</th>
                                    <th>Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Expense exp : expenses) { %>
                                    <tr>
                                        <td><%= exp.getDate() %></td>
                                        <td><%= exp.getCategory() %></td>
                                        <td><%= exp.getDescription() %></td>
                                        <td>$<%= String.format("%.2f", exp.getAmount()) %></td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                        <div class="chart-container" style="margin-top: 30px;">
                            <canvas id="expenseChart"></canvas>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <a href="add_expense.jsp" class="fab" title="Add Expense">+</a>
    <script src="js/main.js"></script>
</body>
</html>
