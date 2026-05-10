<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String user = (String) session.getAttribute("user");

    String role = (String) session.getAttribute("role");
    if (role == null) {
        role = "STAFF";   // default role
    } else {
        role = role.trim().toUpperCase();
    }
%>



<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="css/style.css">

</head>
<div class="container">

<div class="navbar">
    <div>
        <a href="dashboard.jsp"> Dashboard</a>
    </div>
    <div>
        <a href="logout.jsp"> Logout</a>
    </div>
</div>

<h2> Mobile Shop Inventory System</h2>

<p>
    Welcome, <b><%= user %></b> (<%= role %>)
</p>

<hr><br>

<% if ("ADMIN".equals(role)) { %>
<a class="btn btn-primary" href="addMobile.jsp"> Add Mobile</a>
    <a class="btn btn-success" href="viewMobiles.jsp"> View Mobiles</a>
    <a class="btn btn-warning" href="ExportMobilesCSVServlet"> Export CSV</a>

<% } else if ("STAFF".equals(role)) { %>
    <a class="btn btn-success" href="viewMobiles.jsp"> View Mobiles</a>

<% } else if ("CASHIER".equals(role)) { %>
    <a class="btn btn-success" href="viewMobiles.jsp"> View Stock</a>
    <a class="btn btn-primary" href="cart.jsp"> Billing</a>
<% } %>

</div>

</html>
