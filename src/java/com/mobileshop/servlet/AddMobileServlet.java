package com.mobileshop.servlet;

import com.mobileshop.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddMobileServlet")
public class AddMobileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO mobiles (brand, model, price, quantity) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, brand);
            ps.setString(2, model);
            ps.setDouble(3, price);
            ps.setInt(4, quantity);

            ps.executeUpdate();

            response.sendRedirect("viewMobiles.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
