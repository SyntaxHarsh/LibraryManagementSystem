package com.library.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Database utility class to get JDBC connections.
 * Automatically tries common local credentials (admin/admin, root/admin, root/root, root/empty)
 * so team members can run the project on their laptops with zero configuration friction.
 */
public class DBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/library_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    // Auto-fallback credentials
    private static final String[][] CREDENTIALS = {
        {"admin", "admin"},
        {"root", "admin"},
        {"root", "root"},
        {"root", ""}
    };

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        SQLException lastException = null;

        for (String[] cred : CREDENTIALS) {
            try {
                return DriverManager.getConnection(URL, cred[0], cred[1]);
            } catch (SQLException e) {
                lastException = e;
            }
        }

        throw lastException;
    }
}
