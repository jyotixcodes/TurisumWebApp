package MASTER.Dao;

import java.sql.*;
import MASTER.Dto.RegisterDto;
import MASTER.Utilities.ConnectionUtilities;

public class RegisterDao {
    private Connection cn = null;
    private Statement st = null;
    private ResultSet rs = null;
    private PreparedStatement ps = null;

    private String insert_sql = "INSERT INTO register (uname, fname, lname, pnumber, uemail, pass) VALUES (?, ?, ?, ?, ?, ?)";
    private String update_sql = "UPDATE register SET pass=? WHERE uname=?";
    private String check_sql = "SELECT * FROM register WHERE uname=? AND pass=?";

    public boolean checkLogin(String uname, String pass) {
        boolean flag = false;
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(check_sql);
            ps.setString(1, uname);
            ps.setString(2, pass);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                flag = true;
            }
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            closeResources();
        }
        return flag;
    }

    public void insertData(RegisterDto rdao) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(insert_sql);
            ps.setString(1, rdao.getUname());
            ps.setString(2, rdao.getFname());
            ps.setString(3, rdao.getLname());
            ps.setString(4, rdao.getPnumber());  // Now using setString
            ps.setString(5, rdao.getUemail());
            ps.setString(6, rdao.getPass());
            ps.executeUpdate();
            System.out.println("Data inserted successfully!");
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            closeResources();
        }
    }

    public void updateData(RegisterDto rdto) {
        try {
            ConnectionUtilities con = new ConnectionUtilities();
            cn = con.getconn();
            ps = cn.prepareStatement(update_sql);
            ps.setString(1, rdto.getPass());
            ps.setString(2, rdto.getUname());
            ps.executeUpdate();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            closeResources();
        }
    }

    private void closeResources() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (st != null) st.close();
            if (cn != null) cn.close();
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
}
