package MASTER.Dao;

import java.sql.*;
import MASTER.Dto.FlightDto;
import MASTER.Utilities.ConnectionUtilities;

public class FlightDao {

    private Connection cn = null;
    private PreparedStatement ps = null;

    // ✅ Added ticket_price column
    private String insert_sql =
        "INSERT INTO flights (flight_name, flight_no, origin, destination, flight_date, takeoff_time, landing_time, flight_logo, price) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private String delete_sql =
        "DELETE FROM flights WHERE FLIGHT_NO = ?";

    public ResultSet searchFlights(String origin, String destination, Date flightDate) {
        ResultSet rs = null;
        try {
            Connection cn = ConnectionUtilities.getconn();   // ✅ fixed
            PreparedStatement ps = cn.prepareStatement(
                "SELECT * FROM flights WHERE ORIGIN = ? AND DESTINATION = ? AND FLIGHT_DATE = ? ORDER BY FLIGHT_DATE"
            );
            ps.setString(1, origin);
            ps.setString(2, destination);
            ps.setDate(3, flightDate);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet searchAlternativeFlights(String origin, String destination, Date flightDate) {
        ResultSet rs = null;
        try {
            Connection con = ConnectionUtilities.getconn();   // ✅ fixed
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM flights WHERE ORIGIN = ? AND DESTINATION = ? AND FLIGHT_DATE <> ? ORDER BY FLIGHT_DATE LIMIT 15"
            );
            ps.setString(1, origin);
            ps.setString(2, destination);
            ps.setDate(3, flightDate);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet searchAllFlights(String origin, String destination) {
        ResultSet rs = null;
        try {
            Connection con = ConnectionUtilities.getconn();   // ✅ fixed
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM flights WHERE ORIGIN = ? AND DESTINATION = ? ORDER BY FLIGHT_DATE"
            );
            ps.setString(1, origin);
            ps.setString(2, destination);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet getAllFlights() {
        ResultSet rs = null;
        try {
            Connection con = ConnectionUtilities.getconn();   // ✅ fixed
            PreparedStatement ps = con.prepareStatement("SELECT * FROM flights ORDER BY FLIGHT_DATE");
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public void deleteDataByFlightNo(String flightNo) {
        try {
            cn = ConnectionUtilities.getconn();   // ✅ fixed
            ps = cn.prepareStatement(delete_sql);
            ps.setString(1, flightNo);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                System.out.println("Flight deleted successfully! Flight No: " + flightNo);
            } else {
                System.out.println("No flight found with Flight No: " + flightNo);
            }
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (cn != null) cn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public void insertData(FlightDto fdao) {
        try {
            cn = ConnectionUtilities.getconn();   // ✅ fixed
            ps = cn.prepareStatement(insert_sql);

            // Generate URL based on flight_name
            String flight_logo = "https://yourdomain.com/logos/" + fdao.getFlight_name() + ".png";

            ps.setString(1, fdao.getFlight_name());
            ps.setString(2, fdao.getFlight_no());
            ps.setString(3, fdao.getOrigin());
            ps.setString(4, fdao.getDestination());
            ps.setDate(5, fdao.getFlight_date());
            ps.setTime(6, fdao.getTakeoff_time());
            ps.setTime(7, fdao.getLanding_time());
            ps.setString(8, flight_logo);
            ps.setDouble(9, fdao.getPrice());  // ✅ Add ticket price

            ps.executeUpdate();
            System.out.println("Data inserted successfully with URL and price!");

        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (cn != null) cn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}