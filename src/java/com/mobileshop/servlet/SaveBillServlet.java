package com.mobileshop.servlet;

import com.mobileshop.util.DBConnection;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;

import java.io.IOException;
import java.sql.*;
import java.util.List;
import java.util.Map;

@WebServlet("/SaveBillServlet")
public class SaveBillServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("user") == null ||
            !"CASHIER".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, Object>> cart =
            (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        String cashier = (String) session.getAttribute("user");

        double totalAmount = 0;
        for (Map<String, Object> item : cart) {
            totalAmount += (double) item.get("price") * (int) item.get("qty");
        }

        int billId = 0;

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ INSERT BILL
            PreparedStatement psBill = con.prepareStatement(
                "INSERT INTO bills (bill_date, cashier, total_amount) VALUES (GETDATE(), ?, ?)",
                Statement.RETURN_GENERATED_KEYS
            );
            psBill.setString(1, cashier);
            psBill.setDouble(2, totalAmount);
            psBill.executeUpdate();

            ResultSet rs = psBill.getGeneratedKeys();
            if (rs.next()) {
                billId = rs.getInt(1);
            }

            // 2️⃣ INSERT BILL ITEMS
            PreparedStatement psItem = con.prepareStatement(
                "INSERT INTO bill_items (bill_id, brand, model, price, quantity, subtotal) " +
                "VALUES (?, ?, ?, ?, ?, ?)"
            );

            // 3️⃣ REDUCE STOCK
            PreparedStatement psStock = con.prepareStatement(
                "UPDATE mobiles SET quantity = quantity - ? WHERE brand = ? AND model = ?"
            );

            for (Map<String, Object> item : cart) {
                double price = (double) item.get("price");
                int qty = (int) item.get("qty");

                psItem.setInt(1, billId);
                psItem.setString(2, (String) item.get("brand"));
                psItem.setString(3, (String) item.get("model"));
                psItem.setDouble(4, price);
                psItem.setInt(5, qty);
                psItem.setDouble(6, price * qty);
                psItem.executeUpdate();

                psStock.setInt(1, qty);
                psStock.setString(2, (String) item.get("brand"));
                psStock.setString(3, (String) item.get("model"));
                psStock.executeUpdate();
            }

            // 4️⃣ CLEAR CART
            session.removeAttribute("cart");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=true");
            return;
        }

        // 5️⃣ OPEN RECEIPT
        response.sendRedirect("receipt.jsp?billId=" + billId);
    }
}
