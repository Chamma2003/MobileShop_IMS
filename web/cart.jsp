<%@ page import="java.util.*" %>

<%
    // Security check
    if (session.getAttribute("user") == null ||
        !"CASHIER".equals(((String) session.getAttribute("role")).trim().toUpperCase())) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    List<Map<String, Object>> cart =
        (List<Map<String, Object>>) session.getAttribute("cart");

    if (cart == null) {
        cart = new ArrayList<>();
        session.setAttribute("cart", cart);
    }

    double grandTotal = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Billing Cart</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">

    <!-- NAVBAR -->
    <div class="navbar">
        <div>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="viewMobiles.jsp">View Stock</a>
        </div>
        <div>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <h2>Billing Cart</h2>

    <table>
        <tr>
            <th>Brand</th>
            <th>Model</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Total</th>
            <th>Action</th>
        </tr>

        <%
            for (Map<String, Object> item : cart) {
                double price = (double) item.get("price");
                int qty = (int) item.get("qty");
                double total = price * qty;
                grandTotal += total;
        %>
        <tr>
            <td><%= item.get("brand") %></td>
            <td><%= item.get("model") %></td>
            <td><%= price %></td>

            <td>
                <a class="btn btn-warning"
                   href="UpdateCartQtyServlet?action=decrease&brand=<%= item.get("brand") %>&model=<%= item.get("model") %>">?</a>

                <b style="margin:0 8px;"><%= qty %></b>

                <a class="btn btn-success"
                   href="UpdateCartQtyServlet?action=increase&brand=<%= item.get("brand") %>&model=<%= item.get("model") %>">?</a>
            </td>

            <td><%= total %></td>

            <td>
                <a class="btn btn-danger"
                   href="RemoveFromCartServlet?brand=<%= item.get("brand") %>&model=<%= item.get("model") %>"
                   onclick="return confirm('Remove this item from cart?');">
                   Remove
                </a>
            </td>
        </tr>
        <% } %>

        <tr>
            <td colspan="4" class="total">Grand Total</td>
            <td colspan="2" class="total">LKR <%= grandTotal %></td>
        </tr>
    </table>

    <br>

    <form action="SaveBillServlet" method="post" style="display:inline;">
        <button class="btn btn-success" type="submit">Save Bill</button>
    </form>

    <a class="btn btn-danger" href="clearCart.jsp">Clear Cart</a>

</div>
</body>
</html>
