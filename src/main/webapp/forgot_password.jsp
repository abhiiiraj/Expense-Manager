<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - Expense Manager</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-container">
        <h2>Reset Password</h2>
        
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
        %>
            <div class="alert error"><%= error %></div>
        <% } %>

        <form action="forgot-password" method="post">
            <div class="form-group">
                <label for="email">Enter your registered email</label>
                <input type="email" id="email" name="email" required>
            </div>
            <button type="submit" class="btn">Continue</button>
        </form>
        <div class="links">
            <p><a href="login.jsp">Back to Login</a></p>
        </div>
    </div>
    <script src="js/main.js"></script>
</body>
</html>
