package MASTER.Dao;

import MASTER.Dto.BookingDto;
import MASTER.Model.CartItem;
import MASTER.Utilities.ConnectionUtilities;

import java.sql.*;
import java.util.List;

public class BookingDao {
    
    public int createBooking(BookingDto booking) throws SQLException {
        String sql = "INSERT INTO bookings (uname, customer_name, email, phone, item_name, quantity, adults, children, total_amount, booking_date) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = ConnectionUtilities.getconn();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, booking.getUname());
            pstmt.setString(2, booking.getCustomerName());
            pstmt.setString(3, booking.getEmail());
            pstmt.setString(4, booking.getPhone());
            pstmt.setString(5, booking.getItemName());
            pstmt.setInt(6, booking.getQuantity());
            pstmt.setInt(7, booking.getAdults());
            pstmt.setInt(8, booking.getChildren());
            pstmt.setDouble(9, booking.getTotalAmount());
            
            // ✅ Insert booking date (if null, use current timestamp)
            if (booking.getBookingDate() != null) {
                pstmt.setTimestamp(10, booking.getBookingDate());
            } else {
                pstmt.setTimestamp(10, new Timestamp(System.currentTimeMillis()));
            }
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1); // Return generated booking ID
                    }
                }
            }
            return -1; // Return -1 if insertion failed
        }
    }
    
    public boolean processMultipleBookings(List<CartItem> cart, String uname, String customerName, 
                                           String email, String phone) throws SQLException {
        Connection conn = null;
        try {
            conn = ConnectionUtilities.getconn();
            conn.setAutoCommit(false); // Start transaction
            
            String sql = "INSERT INTO bookings (uname, customer_name, email, phone, item_name, quantity, adults, children, total_amount, booking_date) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                for (CartItem item : cart) {
                    BookingDto booking = new BookingDto();
                    booking.setUname(uname);
                    booking.setCustomerName(customerName);
                    booking.setEmail(email);
                    booking.setPhone(phone);
                    booking.setItemName(item.getItemName());
                    
                    if ("hotel".equalsIgnoreCase(item.getBookingType())) {
                        booking.setAdults(item.getCapacityAdults());
                        booking.setChildren(item.getChildQty());
                        booking.setQuantity(item.getNights());
                    } else {
                        booking.setAdults(0);
                        booking.setChildren(0);
                        booking.setQuantity(item.getQuantity());
                    }
                    
                    booking.setTotalAmount(item.getTotalPrice());
                    booking.setBookingDate(new Timestamp(System.currentTimeMillis()));
                    
                    pstmt.setString(1, booking.getUname());
                    pstmt.setString(2, booking.getCustomerName());
                    pstmt.setString(3, booking.getEmail());
                    pstmt.setString(4, booking.getPhone());
                    pstmt.setString(5, booking.getItemName());
                    pstmt.setInt(6, booking.getQuantity());
                    pstmt.setInt(7, booking.getAdults());
                    pstmt.setInt(8, booking.getChildren());
                    pstmt.setDouble(9, booking.getTotalAmount());
                    pstmt.setTimestamp(10, booking.getBookingDate());
                    
                    pstmt.addBatch();
                }
                pstmt.executeBatch();
            }
            
            conn.commit();
            return true;
            
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }
}