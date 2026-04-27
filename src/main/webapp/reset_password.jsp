<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Set New Password - Expense Manager</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-container">
        <h2>Set New Password</h2>
        
        <% 
            String error = request.getParameter("error");
            String email = request.getParameter("email");
            if (error != null) { 
        %>
            <div class="alert error"><%= error %></div>
        <% } %>

        <form action="reset-password" method="post">
            <!-- Hidden field to pass the email -->
            <input type="hidden" name="email" value="<%= email != null ? email : "" %>">
            
            <div class="form-group">
                <label for="newPassword">New Password</label>
                <input type="password" id="newPassword" name="newPassword" required minlength="6">
            </div>
            <button type="submit" class="btn">Reset Password</button>
        </form>
        <div class="links">
            <p><a href="login.jsp">Back to Login</a></p>
        </div>
    </div>
    <script src="js/main.js"></script>
</body>
</html>
