<%-- 
    Document   : addMobile
    Created on : Dec 21, 2025, 5:56:00 PM
    Author     : chama
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="css/style.css">

    </head>
    <body>
        <%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2>Add Mobile Phone</h2>

<form action="AddMobileServlet" method="post">
    Brand: <input type="text" name="brand" required><br><br>
    Model: <input type="text" name="model" required><br><br>
    Price: <input type="number" step="0.01" name="price" required><br><br>
    Quantity: <input type="number" name="quantity" required><br><br>

    <button type="submit">Add Mobile</button>
</form>

<br>
<a href="dashboard.jsp"> Back to Dashboard</a>

    </body>
</html>
