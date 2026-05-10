<%@ page import="java.sql.*" %>
<%@ page import="com.mobileshop.util.DBConnection" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    String brand = "";
    String model = "";
    double price = 0;
    int quantity = 0;

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM mobiles WHERE mobile_id=?"
        );
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            brand = rs.getString("brand");
            model = rs.getString("model");
            price = rs.getDouble("price");
            quantity = rs.getInt("quantity");
        }
    } catch (Exception e) {
        out.println(e.getMessage());
    }
%>

<h2>Edit Mobile</h2>

<form action="UpdateMobileServlet" method="post">
    <input type="hidden" name="id" value="<%= id %>">

    Brand:
    <input type="text" name="brand" value="<%= brand %>" required><br><br>

    Model:
    <input type="text" name="model" value="<%= model %>" required><br><br>

    Price:
    <input type="number" step="0.01" name="price" value="<%= price %>" required><br><br>

    Quantity:
    <input type="number" name="quantity" value="<%= quantity %>" required><br><br>

    <button type="submit">Update Mobile</button>
</form>

<br>
<a href="viewMobiles.jsp"> Back</a>
