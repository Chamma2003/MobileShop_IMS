package com.mobileshop.test;

import com.mobileshop.util.DBConnection;

public class TestDB {
    public static void main(String[] args) {
        if (DBConnection.getConnection() != null) {
            System.out.println("DB OK");
        } else {
            System.out.println("DB FAILED");
        }
    }
}
