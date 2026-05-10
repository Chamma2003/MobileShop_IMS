<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="css/style.css">

</head>
<body>
    <h2>Mobile Shop Login</h2>

    <form action="LoginServlet" method="post">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        <button type="submit">Login</button>
    </form>

    <%
        if (request.getParameter("error") != null) {
    %>
        <p style="color:red;">Invalid login</p>
    <%
        }
    %>
</body>
</html>
