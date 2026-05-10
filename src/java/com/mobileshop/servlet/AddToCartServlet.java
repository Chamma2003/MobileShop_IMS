package com.mobileshop.servlet;

import com.mobileshop.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // 🔐 Security check
        if (session.getAttribute("user") == null ||
            !"CASHIER".equals(((String) session.getAttribute("role")).trim().toUpperCase())) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        double price = Double.parseDouble(request.getParameter("price"));
        int qty = Integer.parseInt(request.getParameter("qty"));

        // ❌ Prevent invalid quantity
        if (qty <= 0) {
            response.sendRedirect("viewMobiles.jsp");
            return;
        }

        /* ===============================
           1️⃣ CHECK AVAILABLE STOCK
           =============================== */
        int availableStock = 0;

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT quantity FROM mobiles WHERE brand=? AND model=?"
            );
            ps.setString(1, brand);
            ps.setString(2, model);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                availableStock = rs.getInt("quantity");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        /* ===============================
           2️⃣ GET CART FROM SESSION
           =============================== */
        List<Map<String, Object>> cart =
            (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean itemFound = false;

        /* ===============================
           3️⃣ MERGE ITEM IF EXISTS
           =============================== */
        for (Map<String, Object> item : cart) {
            if (item.get("brand").equals(brand) &&
                item.get("model").equals(model)) {

                int existingQty = (int) item.get("qty");

                // ❌ Prevent exceeding stock
                if (existingQty + qty > availableStock) {
                    response.sendRedirect("viewMobiles.jsp?error=nostock");
                    return;
                }

                item.put("qty", existingQty + qty);
                itemFound = true;
                break;
            }
        }

        /* ===============================
           4️⃣ ADD NEW ITEM
           =============================== */
        if (!itemFound) {

            if (qty > availableStock) {
                response.sendRedirect("viewMobiles.jsp?error=nostock");
                return;
            }

            Map<String, Object> newItem = new HashMap<>();
            newItem.put("brand", brand);
            newItem.put("model", model);
            newItem.put("price", price);
            newItem.put("qty", qty);
            cart.add(newItem);
        }

        /* ===============================
           5️⃣ SAVE CART
           =============================== */
        session.setAttribute("cart", cart);

        response.sendRedirect("viewMobiles.jsp");
    }
}
