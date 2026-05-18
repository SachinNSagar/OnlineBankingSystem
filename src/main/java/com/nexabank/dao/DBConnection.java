package com.nexabank.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Database connection utility using JDBC and MySQL.
 * Provides a singleton connection to the nexabank database.
 */
public class DBConnection {

    // ============================================================
    // CONFIGURE YOUR MYSQL DATABASE SETTINGS HERE
    // ============================================================
    private static final String DB_URL      = "jdbc:mysql://localhost:3306/nexabank?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String DB_USER     = "root";
    private static final String DB_PASSWORD = "";
    private static final String DB_DRIVER   = "com.mysql.cj.jdbc.Driver";
    // ============================================================

    private static Connection connection = null;

    private DBConnection() {}

    /**
     * Returns a JDBC Connection to the MySQL nexabank database.
     * Re-creates the connection if it has been closed.
     */
    public static Connection getConnection() throws SQLException {
        try {
            if (connection == null || connection.isClosed()) {
                Class.forName(DB_DRIVER);
                connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            }
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. Add mysql-connector-java to your classpath.", e);
        }
        return connection;
    }

    /**
     * Closes the current database connection.
     */
    public static void closeConnection() {
        if (connection != null) {
            try {
                connection.close();
                connection = null;
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
