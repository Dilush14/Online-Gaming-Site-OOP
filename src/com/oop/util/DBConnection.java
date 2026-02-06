package com.oop.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection{
	
	private static final String JDBC_URL = "jdbc:mysql://localhost:3306/online_gaming";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Dilush@2002";
    
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        }
        
        catch (ClassNotFoundException e) {
            System.out.println("MySQL JDBC Driver not found!");
            e.printStackTrace();
        }
    }
    
    public static Connection getDBConnection() throws SQLException {
        return DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD);
    }
}