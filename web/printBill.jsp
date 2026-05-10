<%@ page import="java.util.*" %>

<%
    List<Map<String, Object>> cart =
        (List<Map<String, Object>>) session.getAttribute("billCart");

    if (cart == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String billNo = (String) session.getAttribute("billNo");
    String billDate = (String) session.getAttribute("billDate");
    String cashier = (String) session.getAttribute("billCashier");
    double billTotal = (double) session.getAttribute("billTotal");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receipt</title>

    <style>
        body {
            font-family: monospace;
            background: #f4f4f4;
        }

        .receipt {
            width: 420px;
            background: #fff;
            margin: 30px auto;
            padding: 20px;
            border: 1px dashed #333;
        }

        h2, h4 {
            text-align: center;
            margin: 5px 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        th, td {
            padding: 6px;
            border-bottom: 1px dotted #aaa;
        }

        .total {
            font-weight: bold;
            text-align: right;
        }

        .center {
            text-align: center;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            margin: 5px;
        }

        .btn-print {
            background: #28a745;
            color: white;
        }

        .btn-back {
            background: #007bff;
            color: white;
            text-decoration: none;
            padding: 6px 12px;
            display: inline-block;
        }

        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>

<body>

<div class="receipt">

    <h2>? Mobile Shop</h2>
    <h4>Official Receipt</h4>

    <p>
        <b>Bill No:</b> <%= billNo %><br>
        <b>Date:</b> <%= billDate %><br>
        <b>Cashier:</b> <%= cashier %>
    </p>

    <table>
        <tr>
            <th>Item</th>
            <th>Qty</th>
            <th>Total</th>
        </tr>

        <%
            for (Map<String, Object> item : cart) {
                double price = (double) item.get("price");
                int qty = (int) item.get("qty");
        %>
        <tr>
            <td><%= item.get("brand") %> <%= item.get("model") %></td>
            <td class="center"><%= qty %></td>
            <td class="center"><%= price * qty %></td>
        </tr>
        <% } %>

        <tr>
            <td colspan="2" class="total">Grand Total</td>
            <td class="total">LKR <%= billTotal %></td>
        </tr>
    </table>

    <p class="center">Thank you for your purchase</p>

    <div class="center no-print">
        <button class="btn btn-print" onclick="window.print()">Print</button>
        <br><br>
        <a class="btn-back" href="dashboard.jsp">Back to Dashboard</a>
    </div>

</div>

</body>
</html>
