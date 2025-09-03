package MASTER.Dao;

import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import MASTER.Dto.HotelDto;
import MASTER.Utilities.ConnectionUtilities;

public class HotelDao {
    private Connection cn = null;
    private PreparedStatement ps = null;

    private String insert_sql = 
        "INSERT INTO HOTELS (hotel_name, location, price_per_night, contact_number, email, capacity_adults, capacity_children, image_url1, rating) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private String delete_sql = 
        "DELETE FROM HOTELS WHERE hotel_name = ? AND location = ?";

    private String selectAll_sql = 
        "SELECT ID, hotel_name, location, price_per_night, contact_number, email, capacity_adults, capacity_children, image_url1, rating FROM HOTELS ORDER BY ID DESC";

    private String searchByLocation_sql = 
        "SELECT ID, hotel_name, location, price_per_night, contact_number, email, capacity_adults, capacity_children, image_url1, rating FROM HOTELS WHERE location LIKE ? ORDER BY ID DESC";

    public ArrayList<HotelDto> getAllHotelsList() {
        ArrayList<HotelDto> hotelList = new ArrayList<>();
        try {
            cn = new ConnectionUtilities().getconn();
            ps = cn.prepareStatement(selectAll_sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                HotelDto hdto = new HotelDto();
                hdto.setId(rs.getInt("ID")); // Use uppercase ID
                hdto.setHotel_name(rs.getString("hotel_name"));
                hdto.setLocation(rs.getString("location"));
                hdto.setPrice_per_night(rs.getBigDecimal("price_per_night"));
                hdto.setContact_number(rs.getString("contact_number"));
                hdto.setEmail(rs.getString("email"));
                hdto.setCapacity_adults(rs.getInt("capacity_adults"));
                hdto.setCapacity_children(rs.getInt("capacity_children"));
                hdto.setRating(rs.getBigDecimal("rating"));
                hdto.setImage_url(rs.getString("image_url1")); // Use image_url1 from DB
                hotelList.add(hdto);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (cn != null) cn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return hotelList;
    }

    public ArrayList<HotelDto> searchHotelsByLocation(String location) {
        ArrayList<HotelDto> hotelList = new ArrayList<>();
        try {
            cn = new ConnectionUtilities().getconn();
            ps = cn.prepareStatement(searchByLocation_sql);
            ps.setString(1, "%" + location + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                HotelDto hdto = new HotelDto();
                hdto.setId(rs.getInt("ID")); // Use uppercase ID
                hdto.setHotel_name(rs.getString("hotel_name"));
                hdto.setLocation(rs.getString("location"));
                hdto.setPrice_per_night(rs.getBigDecimal("price_per_night"));
                hdto.setContact_number(rs.getString("contact_number"));
                hdto.setEmail(rs.getString("email"));
                hdto.setCapacity_adults(rs.getInt("capacity_adults"));
                hdto.setCapacity_children(rs.getInt("capacity_children"));
                hdto.setRating(rs.getBigDecimal("rating"));
                hdto.setImage_url(rs.getString("image_url1")); // Use image_url1 from DB
                hotelList.add(hdto);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (cn != null) cn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return hotelList;
    }

    public int deleteDataByHotelName(String hotelName, String location) {
        int rows = 0;
        try {
            cn = new ConnectionUtilities().getconn();
            ps = cn.prepareStatement(delete_sql);
            ps.setString(1, hotelName);
            ps.setString(2, location);
            rows = ps.executeUpdate();
            
            if (rows > 0) {
                System.out.println("Hotel deleted successfully! Name: " + hotelName + ", Location: " + location);
            } else {
                System.out.println("No hotel found with Name: " + hotelName + " and Location: " + location);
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
        return rows;
    }

    public void insertData(HotelDto hdto) {
        try {
            cn = new ConnectionUtilities().getconn();
            ps = cn.prepareStatement(insert_sql);
            
            String imageUrl = hdto.getImage_url();
            if (imageUrl == null || imageUrl.trim().isEmpty()) {
                imageUrl = "https://images.unsplash.com/photo-1564501049412-61c2a3083791";
            }

            ps.setString(1, hdto.getHotel_name());
            ps.setString(2, hdto.getLocation());
            ps.setBigDecimal(3, hdto.getPrice_per_night());
            ps.setString(4, hdto.getContact_number());
            ps.setString(5, hdto.getEmail());
            ps.setInt(6, hdto.getCapacity_adults());
            ps.setInt(7, hdto.getCapacity_children());
            ps.setString(8, imageUrl);
            ps.setBigDecimal(9, hdto.getRating());

            ps.executeUpdate();
            System.out.println("Hotel data inserted successfully!");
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

    public HotelDto getHotelById(int hotelId) {
        HotelDto hotel = null;
        try {
            cn = new ConnectionUtilities().getconn();
            String sql = "SELECT ID, hotel_name, location, price_per_night, contact_number, email, capacity_adults, capacity_children, image_url1, rating FROM HOTELS WHERE ID = ?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, hotelId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                hotel = new HotelDto();
                hotel.setId(rs.getInt("ID"));
                hotel.setHotel_name(rs.getString("hotel_name"));
                hotel.setLocation(rs.getString("location"));
                hotel.setPrice_per_night(rs.getBigDecimal("price_per_night"));
                hotel.setContact_number(rs.getString("contact_number"));
                hotel.setEmail(rs.getString("email"));
                hotel.setCapacity_adults(rs.getInt("capacity_adults"));
                hotel.setCapacity_children(rs.getInt("capacity_children"));
                hotel.setRating(rs.getBigDecimal("rating"));
                hotel.setImage_url(rs.getString("image_url1"));
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (cn != null) cn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return hotel;
    }
}
