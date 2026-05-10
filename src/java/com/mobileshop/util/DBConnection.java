package com.mobileshop.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            String url = "jdbc:sqlserver://localhost\\SQLEXPRESS;"
           + "databaseName=MobileShopDB;"
           + "encrypt=true;"
           + "trustServerCertificate=true";


            String user = "sa";
            String password = "Chamma@2003";

            con = DriverManager.getConnection(url, user, password);

            System.out.println("DB CONNECTED SUCCESSFULLY");

        } catch (Exception e) {
            System.out.println("DB CONNECTION FAILED");
            e.printStackTrace();
        }

        return con;
    }
}
