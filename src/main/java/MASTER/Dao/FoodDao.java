package MASTER.Dao;

import java.sql.*;
import MASTER.Dto.FoodDto;
import MASTER.Utilities.ConnectionUtilities;

public class FoodDao {

    private Connection cn = null;
    private PreparedStatement ps = null;

    // ✅ Insert SQL (no food_name, matches table)
    private String insert_sql = 
        "INSERT INTO foods (meal_type, cuisine_type, price, food_type) VALUES (?, ?, ?, ?)";

    // ✅ Delete SQL (based on meal_type and food_type)
    private String delete_sql =
        "DELETE FROM foods WHERE meal_type = ? AND cuisine_type = ? AND food_type = ?";

    // Get all food items ordered by meal type, food_type, and cuisine_type
    public ResultSet getAllFoodItems() {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM foods ORDER BY meal_type, food_type, cuisine_type"
            );
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }
 // Get grouped food items with Veg and Non-Veg prices combined
    public ResultSet getGroupedFoodItems() {
        ResultSet rs = null;
        try {
            Connection con = new ConnectionUtilities().getconn();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM food_price_summary");
            rs = ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }


    // Delete food item by meal_type, cuisine_type, and food_type
    public void deleteDataByMealTypeCuisineTypeAndFoodType(String mealType, String cuisineType, String foodType) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(delete_sql);
            ps.setString(1, mealType);
            ps.setString(2, cuisineType);
            ps.setString(3, foodType);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                System.out.println("Food item deleted successfully! Meal: " + mealType + ", Cuisine: " + cuisineType + ", Type: " + foodType);
            } else {
                System.out.println("No food item found with Meal Type: " + mealType + ", Cuisine: " + cuisineType + ", Type: " + foodType);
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

    // Insert new food item
    public void insertData(FoodDto fdto) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(insert_sql);

            ps.setString(1, fdto.getMealType());
            ps.setString(2, fdto.getCuisineType());
            ps.setDouble(3, fdto.getPrice());
            ps.setString(4, fdto.getFoodtype());

            ps.executeUpdate();
            System.out.println("Food item inserted successfully with price and type!");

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