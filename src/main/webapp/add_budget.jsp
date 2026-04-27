<%@ page import="com.expensemanager.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Set Budget - Expense Manager</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="navbar">
        <h1>Expense Manager</h1>
        <div>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="logout" class="logout">Logout</a>
        </div>
    </div>

    <div class="auth-container" style="margin-top: 50px;">
        <h2>Set Monthly Budget limit</h2>
        
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
        %>
            <div class="alert error"><%= error %></div>
        <% } %>

        <form action="add-budget" method="post">
            <div class="form-group">
                <label for="category">Category</label>
                <select id="category" name="category" required>
                    <option value="Food & Dining">Food & Dining</option>
                    <option value="Transportation">Transportation</option>
                    <option value="Housing">Housing</option>
                    <option value="Utilities">Utilities</option>
                    <option value="Entertainment">Entertainment</option>
                    <option value="Shopping">Shopping</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="form-group">
                <label for="limitAmount">Monthly Limit ($)</label>
                <input type="number" step="0.01" id="limitAmount" name="limitAmount" required>
            </div>
            
            <button type="submit" class="btn">Save Budget</button>
        </form>
    </div>
    <script src="js/main.js"></script>
</body>
</html>
