<%@ page import="java.sql.*" %>
<%@ page import="com.mobileshop.util.DBConnection" %>

<%
    String billIdParam = request.getParameter("billId");

    if (billIdParam == null) {
        out.println("<h3 style='color:red'>Bill ID missing</h3>");
        return;
    }

    int billId = Integer.parseInt(billIdParam);

    Connection con = DBConnection.getConnection();

    PreparedStatement psBill =
        con.prepareStatement("SELECT * FROM bills WHERE bill_id = ?");
    psBill.setInt(1, billId);

    ResultSet billRs = psBill.executeQuery();

    if (!billRs.next()) {
        out.println("<h3 style='color:red'>Bill not found</h3>");
        return;
    }

    String billDate = billRs.getString("bill_date");
    String cashier = billRs.getString("cashier");
    double totalAmount = billRs.getDouble("total_amount");

    PreparedStatement psItems =
        con.prepareStatement("SELECT * FROM bill_items WHERE bill_id = ?");
    psItems.setInt(1, billId);

    ResultSet itemRs = psItems.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receipt</title>
    <style>
        body { font-family: monospace; background:#f4f4f4; }
        .receipt {
            width: 420px;
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border: 1px dashed #000;
        }
        h2, h4 { text-align:center; margin:5px; }
        table { width:100%; border-collapse:collapse; }
        td, th { padding:6px; border-bottom:1px dotted #aaa; }
        .right { text-align:right; }
        @media print { .noprint { display:none; } }
    </style>
</head>
<body>

<div class="receipt">
    <h2>? Mobile Shop</h2>
    <h4>Official Receipt</h4>

    <p>
        <b>Bill ID:</b> <%= billId %><br>
        <b>Date:</b> <%= billDate %><br>
        <b>Cashier:</b> <%= cashier %>
    </p>

    <table>
        <tr>
            <th>Item</th>
            <th>Qty</th>
            <th class="right">Total</th>
        </tr>

        <% while (itemRs.next()) { %>
        <tr>
            <td><%= itemRs.getString("brand") %> <%= itemRs.getString("model") %></td>
            <td><%= itemRs.getInt("quantity") %></td>
            <td class="right"><%= itemRs.getDouble("subtotal") %></td>
        </tr>
        <% } %>

        <tr>
            <td colspan="2" class="right"><b>Grand Total</b></td>
            <td class="right"><b>LKR <%= totalAmount %></b></td>
        </tr>
    </table>

    <p style="text-align:center;">Thank you for your purchase ?</p>

    <div class="noprint" style="text-align:center;">
        <button onclick="window.print()">? Print</button><br><br>
        <a href="dashboard.jsp">? Back to Dashboard</a>
    </div>
</div>

</body>
</html>
