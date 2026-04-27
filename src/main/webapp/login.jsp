<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Expense Manager</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-container">
        <h2>Expense Manager Login</h2>
        
        <% 
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            if (error != null) { 
        %>
            <div class="alert error"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="alert success"><%= success %></div>
        <% } %>

        <form action="login" method="post">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn">Login</button>
        </form>
        <div class="links">
            <p>Don't have an account? <a href="register.jsp">Register here</a></p>
            <p><a href="forgot_password.jsp">Forgot Password?</a></p>
        </div>
    </div>
    <script src="js/main.js"></script>
</body>
</html>
