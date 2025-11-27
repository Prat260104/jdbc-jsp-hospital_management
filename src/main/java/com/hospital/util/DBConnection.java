package com.hospital.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {
    private static DBConnection instance;
    private Connection connection;
    private String url;
    private String username;
    private String password;
    private String driver;

    private DBConnection() throws SQLException {
        try {
            // Load database properties
            Properties props = new Properties();
            InputStream input = getClass().getClassLoader().getResourceAsStream("db.properties");
            
            if (input == null) {
                throw new RuntimeException("Unable to find db.properties");
            }
            
            props.load(input);
            
            this.driver = props.getProperty("db.driver");
            this.url = props.getProperty("db.url");
            this.username = props.getProperty("db.username");
            this.password = props.getProperty("db.password");
            
            // Load JDBC driver
            Class.forName(driver);
            
            // Create connection
            this.connection = DriverManager.getConnection(url, username, password);
            
        } catch (ClassNotFoundException e) {
            throw new SQLException("Database driver not found", e);
        } catch (IOException e) {
            throw new SQLException("Error loading database properties", e);
        }
    }

    public Connection getConnection() {
        try {
            // Check if connection is closed or null, create new one
            if (connection == null || connection.isClosed()) {
                connection = DriverManager.getConnection(url, username, password);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connection;
    }

    public static DBConnection getInstance() throws SQLException {
        if (instance == null) {
            synchronized (DBConnection.class) {
                if (instance == null) {
                    instance = new DBConnection();
                }
            }
        } else if (instance.getConnection().isClosed()) {
            instance = new DBConnection();
        }
        return instance;
    }

    public static Connection getDBConnection() throws SQLException {
        return getInstance().getConnection();
    }
}
