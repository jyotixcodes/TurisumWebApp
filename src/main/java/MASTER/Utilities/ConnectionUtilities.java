package MASTER.Utilities;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionUtilities {

    private static final String URL = "jdbc:mysql://localhost:3306/ turisumwebapp ";
    private static final String USER = "root";
    private static final String PASSWORD = "BpRYMsEa1Pf6qJ";

    // ✅ Corrected static method used in your servlet
    public static Connection getconn() {
        Connection cn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Register JDBC driver
            cn = DriverManager.getConnection(URL, USER, PASSWORD); // Establish connection
        } catch (ClassNotFoundException ce) {
            ce.printStackTrace();
        } catch (SQLException se) {
            se.printStackTrace();
        }
        return cn;
    }
}