package MASTER.Dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import MASTER.Dto.TourDto;
import MASTER.Utilities.ConnectionUtilities;

public class TourDao {
    
    private Connection cn = null;
    private PreparedStatement ps = null;

    private String SELECT_ALL = "SELECT * FROM tours ORDER BY id DESC";
    private String SELECT_BY_ID = "SELECT * FROM tours WHERE id = ?";
    private String INSERT_TOUR = "INSERT INTO tours (name, duration, price, description, location, image_url, category, max_capacity, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private String UPDATE_TOUR = "UPDATE tours SET name = ?, duration = ?, price = ?, description = ?, location = ?, image_url = ?, category = ?, max_capacity = ?, is_active = ? WHERE id = ?";
    private String DELETE_TOUR = "DELETE FROM tours WHERE id = ?";
    private String SELECT_PAGINATED = "SELECT * FROM tours WHERE is_active = TRUE ORDER BY id DESC LIMIT ?, ?";
    private String COUNT_TOURS = "SELECT COUNT(*) as total FROM tours WHERE is_active = TRUE";

    public ResultSet getAllTours() {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(SELECT_ALL);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet getToursByPage(int offset, int limit) {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(SELECT_PAGINATED);
            ps.setInt(1, offset);
            ps.setInt(2, limit);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet getTourById(String id) {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(SELECT_BY_ID);
            ps.setString(1, id);
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    public ResultSet getTourById(int id) {
        return getTourById(String.valueOf(id));
    }

    public boolean insertTour(TourDto tourDto) {
        boolean success = false;
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(INSERT_TOUR);
            
            ps.setString(1, tourDto.getName());
            ps.setInt(2, tourDto.getDuration());
            ps.setDouble(3, tourDto.getPrice());
            ps.setString(4, tourDto.getDescription());
            ps.setString(5, tourDto.getLocation());
            ps.setString(6, tourDto.getImageUrl());
            ps.setString(7, tourDto.getCategory() != null ? tourDto.getCategory() : "General");
            ps.setInt(8, tourDto.getMaxCapacity() > 0 ? tourDto.getMaxCapacity() : 20);
            ps.setBoolean(9, tourDto.isActive());

            int rows = ps.executeUpdate();
            success = rows > 0;
            
            if (success) {
                System.out.println("Tour package inserted successfully: " + tourDto.getName());
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return success;
    }

    public boolean updateTour(TourDto tourDto) {
        boolean success = false;
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(UPDATE_TOUR);
            
            ps.setString(1, tourDto.getName());
            ps.setInt(2, tourDto.getDuration());
            ps.setDouble(3, tourDto.getPrice());
            ps.setString(4, tourDto.getDescription());
            ps.setString(5, tourDto.getLocation());
            ps.setString(6, tourDto.getImageUrl());
            ps.setString(7, tourDto.getCategory());
            ps.setInt(8, tourDto.getMaxCapacity());
            ps.setBoolean(9, tourDto.isActive());
            ps.setInt(10, tourDto.getId());

            int rows = ps.executeUpdate();
            success = rows > 0;
            
            if (success) {
                System.out.println("Tour package updated successfully: ID " + tourDto.getId());
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return success;
    }

    public boolean deleteTourById(String id) {
        boolean success = false;
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(DELETE_TOUR);
            ps.setString(1, id);

            int rows = ps.executeUpdate();
            success = rows > 0;
            
            if (success) {
                System.out.println("Tour package deleted successfully: ID " + id);
            } else {
                System.out.println("No tour package found with ID: " + id);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return success;
    }

    public boolean deleteTourById(int id) {
        return deleteTourById(String.valueOf(id));
    }
    
    public ResultSet searchToursByLocation(String location, int offset, int limit) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            Connection connection = con.getconn();
            
            String sql = "SELECT * FROM tours WHERE location LIKE ? AND is_active = 1 ORDER BY id DESC LIMIT ? OFFSET ?";
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, "%" + location + "%");
            ps.setInt(2, limit);
            ps.setInt(3, offset);
            
            return ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public int getTotalSearchCount(String location) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            Connection connection = con.getconn();
            
            String sql = "SELECT COUNT(*) as count FROM tours WHERE location LIKE ? AND is_active = 1";
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, "%" + location + "%");
            
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("count");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalTourCount() {
        int count = 0;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(COUNT_TOURS);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return count;
    }

    public ResultSet getToursWithFilters(String searchTerm, String location, double minPrice, double maxPrice, int offset, int limit) {
        ResultSet rs = null;
        StringBuilder sql = new StringBuilder("SELECT * FROM tours WHERE is_active = TRUE");
        
        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            sql.append(" AND (name LIKE ? OR description LIKE ?)");
        }
        
        if (location != null && !location.trim().isEmpty()) {
            sql.append(" AND location LIKE ?");
        }
        
        if (minPrice > 0) {
            sql.append(" AND price >= ?");
        }
        
        if (maxPrice > 0) {
            sql.append(" AND price <= ?");
        }
        
        sql.append(" ORDER BY id DESC LIMIT ?, ?");
        
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(sql.toString());
            
            int paramIndex = 1;
            
            if (searchTerm != null && !searchTerm.trim().isEmpty()) {
                String pattern = "%" + searchTerm + "%";
                ps.setString(paramIndex++, pattern);
                ps.setString(paramIndex++, pattern);
            }
            
            if (location != null && !location.trim().isEmpty()) {
                ps.setString(paramIndex++, "%" + location + "%");
            }
            
            if (minPrice > 0) {
                ps.setDouble(paramIndex++, minPrice);
            }
            
            if (maxPrice > 0) {
                ps.setDouble(paramIndex++, maxPrice);
            }
            
            ps.setInt(paramIndex++, offset);
            ps.setInt(paramIndex, limit);
            
            rs = ps.executeQuery();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rs;
    }

    private void closeResources() {
        try {
            if (ps != null) ps.close();
            if (cn != null) cn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}