package com.mobileshop.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.*;

@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("user") == null ||
            !"CASHIER".equals(((String) session.getAttribute("role")).trim().toUpperCase())) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        String brand = request.getParameter("brand");
        String model = request.getParameter("model");

        List<Map<String, Object>> cart =
            (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart != null) {
            cart.removeIf(item ->
                item.get("brand").equals(brand) &&
                item.get("model").equals(model)
            );
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}
