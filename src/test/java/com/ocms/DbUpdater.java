package com.ocms;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DbUpdater {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/ocms_db";
        String user = "root";
        String pass = "1596";

        String updateSql = "UPDATE users SET username = ?, password = ? WHERE role = 'ROLE_ADMIN'";

        try (Connection conn = DriverManager.getConnection(url, user, pass);
             PreparedStatement pstmt = conn.prepareStatement(updateSql)) {

            pstmt.setString(1, "Admin");
            pstmt.setString(2, "$2b$10$djXBPMVYQh51lmTcQlOwFumY8pvShw3acEA276ixlqfXqijMs0k2G"); // admin@123 hash

            int affected = pstmt.executeUpdate();
            System.out.println("Admin updated successfully, rows affected: " + affected);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
