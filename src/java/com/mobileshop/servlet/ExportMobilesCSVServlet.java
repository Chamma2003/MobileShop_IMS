package com.mobileshop.servlet;

import com.mobileshop.util.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ExportMobilesCSVServlet")
public class ExportMobilesCSVServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition",
                "attachment; filename=mobile_inventory.csv");

        PrintWriter out = response.getWriter();

        // CSV header
        out.println("ID,Brand,Model,Price,Quantity");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM mobiles");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                out.println(
                    rs.getInt("mobile_id") + "," +
                    rs.getString("brand") + "," +
                    rs.getString("model") + "," +
                    rs.getDouble("price") + "," +
                    rs.getInt("quantity")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        out.flush();
        out.close();
    }
}
