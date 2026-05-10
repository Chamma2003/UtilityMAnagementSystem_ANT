package com.ums.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            String url =
                "jdbc:sqlserver://localhost\\SQLEXPRESS;databaseName=UtilityManagementDB;encrypt=false;trustServerCertificate=true";

            con = DriverManager.getConnection(
                    url,
                    "sa",
                    "Chamma@2003"
            );

            System.out.println("DB CONNECTED SUCCESSFULLY");

        } catch (Exception e) {
            System.out.println("DB CONNECTION FAILED");
            e.printStackTrace();
        }
        return con;
    }
}
