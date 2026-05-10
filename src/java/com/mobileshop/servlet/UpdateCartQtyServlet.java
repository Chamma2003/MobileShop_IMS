package com.mobileshop.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.*;

@WebServlet("/UpdateCartQtyServlet")
public class UpdateCartQtyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Security
        if (session.getAttribute("user") == null ||
            !"CASHIER".equals(((String) session.getAttribute("role")).trim().toUpperCase())) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        String action = request.getParameter("action"); // increase / decrease
        String brand = request.getParameter("brand");
        String model = request.getParameter("model");

        List<Map<String, Object>> cart =
            (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart == null) {
            response.sendRedirect("cart.jsp");
            return;
        }

        Iterator<Map<String, Object>> iterator = cart.iterator();

        while (iterator.hasNext()) {
            Map<String, Object> item = iterator.next();

            if (item.get("brand").equals(brand) &&
                item.get("model").equals(model)) {

                int qty = (int) item.get("qty");

                if ("increase".equals(action)) {
                    item.put("qty", qty + 1);
                }
                else if ("decrease".equals(action)) {
                    if (qty > 1) {
                        item.put("qty", qty - 1);
                    } else {
                        // qty becomes 0 → remove item
                        iterator.remove();
                    }
                }
                break;
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}
