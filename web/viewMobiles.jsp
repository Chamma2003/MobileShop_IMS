<%@ page import="java.sql.*" %>
<%@ page import="com.mobileshop.util.DBConnection" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String role = (String) session.getAttribute("role");
    if (role != null) {
        role = role.trim().toUpperCase();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Mobile Inventory</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">

    <!-- NAVBAR -->
    <div class="navbar">
        <div>
            <a href="dashboard.jsp"> Dashboard</a>
        </div>
        <div>
            <a href="logout.jsp"> Logout</a>
        </div>
    </div>

    <h2> Mobile Inventory</h2>

    <!-- SEARCH -->
    <form method="get" action="viewMobiles.jsp">
        <input type="text" name="keyword"
               placeholder="Search by brand or model"
               value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
        <button class="btn btn-primary" type="submit"> Search</button>
        <a class="btn btn-warning" href="viewMobiles.jsp">Reset</a>
    </form>

    <!-- ADMIN BUTTONS -->
    <% if ("ADMIN".equals(role)) { %>
        <a class="btn btn-primary" href="addMobile.jsp"> Add Mobile</a>
        <a class="btn btn-warning" href="ExportMobilesCSVServlet"> Export CSV</a>
    <% } %>

    <table>
        <tr>
            <th>ID</th>
            <th>Brand</th>
            <th>Model</th>
            <th>Price (LKR)</th>
            <th>Quantity</th>
            <th>Actions</th>
        </tr>

<%
    try {
        Connection con = DBConnection.getConnection();
        String keyword = request.getParameter("keyword");
        PreparedStatement ps;

        if (keyword != null && !keyword.trim().isEmpty()) {
            ps = con.prepareStatement(
                "SELECT * FROM mobiles WHERE brand LIKE ? OR model LIKE ?"
            );
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
        } else {
            ps = con.prepareStatement("SELECT * FROM mobiles");
        }

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("mobile_id") %></td>
            <td><%= rs.getString("brand") %></td>
            <td><%= rs.getString("model") %></td>
            <td><%= rs.getDouble("price") %></td>
            <td><%= rs.getInt("quantity") %></td>
            <td>

                <!-- ADMIN ACTIONS -->
                <% if ("ADMIN".equals(role)) { %>
                    <a class="btn btn-warning"
                       href="editMobile.jsp?id=<%= rs.getInt("mobile_id") %>">Edit</a>

                    <a class="btn btn-danger"
                       href="DeleteMobileServlet?id=<%= rs.getInt("mobile_id") %>"
                       onclick="return confirm('Are you sure?');">Delete</a>

                <!-- CASHIER ACTION -->
                <% } else if ("CASHIER".equals(role)) { %>
                    <form action="AddToCartServlet" method="post" style="display:inline;">
                        <input type="hidden" name="brand" value="<%= rs.getString("brand") %>">
                        <input type="hidden" name="model" value="<%= rs.getString("model") %>">
                        <input type="hidden" name="price" value="<%= rs.getDouble("price") %>">
                        <input type="hidden" name="mobile_id" value="<%= rs.getInt("mobile_id") %>">
                        Qty:
                        <input type="number" name="qty" value="1" min="1" style="width:60px">
                        <button class="btn btn-success" type="submit">Add</button>
                    </form>

                <!-- STAFF -->
                <% } else { %>
                    View only
                <% } %>

            </td>
        </tr>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

    </table>

</div>
</body>
</html>
