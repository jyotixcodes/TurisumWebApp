package MASTER.Dao;

import java.sql.*;
import MASTER.Dto.TrainDto;
import MASTER.Utilities.ConnectionUtilities;

public class TrainDao {

    private Connection cn = null;
    private PreparedStatement ps = null;

    private String insert_sql = 
        "INSERT INTO trains (train_name, train_no, departure, arrival, travel_date, departure_time, arrival_time , URL) VALUES (?, ?, ?, ?, ?, ?, ? ,?)";
    // ✅ Delete based on flight_no only
    private String delete_sql =
        "DELETE FROM trains WHERE TRAIN_NO = ?";

    // ✅ Search trains for the exact date
    public ResultSet searchTrains(String departure, String arrival, Date trainDate) {
        ResultSet rs = null;
        try {
            Connection cn = new ConnectionUtilities().getconn();
            PreparedStatement ps = cn.prepareStatement(
                "SELECT * FROM trains WHERE DEPARTURE = ? AND ARRIVAL = ? AND TRAVEL_DATE = ? ORDER BY TRAVEL_DATE"
            );
            ps.setString(1, departure);
            ps.setString(2, arrival);
            ps.setDate(3, trainDate);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    // ✅ Search alternative trains (different date)
    public ResultSet searchAlternativetrains(String departure, String arrival, Date trainDate) {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM trains WHERE DEPARTURE = ? AND ARRIVAL = ? AND TRAVEL_DATE <> ? ORDER BY TRAVEL_DATE LIMIT 15"
            );
            ps.setString(1, departure);
            ps.setString(2, arrival);
            ps.setDate(3, trainDate);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet searchAllTrains(String departure, String arrival) {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM trains WHERE DEPARTURE = ? AND ARRIVAL = ? ORDER BY TRAVEL_DATE"
            );
            ps.setString(1, departure);
            ps.setString(2, arrival);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet getAllTrains() {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM TRAINS ORDER BY ID ASC, TRAVEL_DATE ASC, DEPARTURE_TIME ASC");
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    // ✅ Delete data
    public void deleteDataByTrainNo(String trainNo) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(delete_sql);
            ps.setString(1, trainNo);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                System.out.println("Train deleted successfully! Train No: " + trainNo);
            } else {
                System.out.println("No Train found with Train No: " + trainNo);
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
    public void insertData(TrainDto tdao) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(insert_sql);

            // Generate URL based on train_name
            String URL = "https://irifm.indianrailways.gov.in/website/custom/images/" 
                    + tdao.getTrain_name() + ".png";

            ps.setString(1, tdao.getTrain_name());
            ps.setString(2, tdao.getTrain_no());
            ps.setString(3, tdao.getDeparture());
            ps.setString(4, tdao.getArrival());
            ps.setDate(5, tdao.getTravel_date());
            ps.setTime(6, tdao.getDeparture_time());
            ps.setTime(7, tdao.getArrival_time());
            ps.setString(8, URL);   // ✅ insert URL

            ps.executeUpdate();
            System.out.println("Data inserted successfully with URL!");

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