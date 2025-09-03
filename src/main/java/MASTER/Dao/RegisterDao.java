package MASTER.Dao;



import java.sql.*;

import MASTER.Dto.RegisterDto;

import MASTER.Utilities.ConnectionUtilities;



public class RegisterDao {

    private Connection cn = null;

    private Statement st = null;

    private ResultSet rs = null;

    private PreparedStatement ps = null;



    // SQL for inserting data into register table with 6 columns

    private String insert_sql = "INSERT INTO register (uname, fname, lname, pnumber, uemail, pass) VALUES (?, ?, ?, ?, ?, ?)";

    private String update_sql = "UPDATE register SET pass=? WHERE uname=?";



    public Boolean checkLogin(String uname, String pass) {

        String check_sql = "SELECT * FROM register WHERE uname=? AND pass=?";

        Boolean flag = false;

        try {

            cn = ConnectionUtilities.getconn(); // ✅ fixed method name

            ps = cn.prepareStatement(check_sql); // ✅ PreparedStatement not Statement

            ps.setString(1, uname);

            ps.setString(2, pass);



            rs = ps.executeQuery(); // ✅ no argument here

            if (rs.next()) {

                flag = true;

            }

        } catch (SQLException se) {

            se.printStackTrace();

        } finally {

            try {

                if (rs != null) rs.close();

                if (ps != null) ps.close();

                if (cn != null) cn.close();

            } catch (SQLException e) {

                e.printStackTrace();

            }

        }

        return flag;

    }



    public void insertData(RegisterDto rdao) {

        try {

            cn = ConnectionUtilities.getconn(); // ✅ fixed method name

            ps = cn.prepareStatement(insert_sql);



            ps.setString(1, rdao.getUname());

            ps.setString(2, rdao.getFname());

            ps.setString(3, rdao.getLname());

            ps.setString(4, rdao.getPnumber());

            ps.setString(5, rdao.getUemail());

            ps.setString(6, rdao.getPass());



            ps.executeUpdate();

            System.out.println("Data inserted successfully!");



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



    public void updateData(RegisterDto rdto) {

        try {

            cn = ConnectionUtilities.getconn(); // ✅ fixed method name

            ps = cn.prepareStatement(update_sql);



            ps.setString(1, rdto.getPass());

            ps.setString(2, rdto.getUname());



            ps.executeUpdate();

            System.out.println("Password updated successfully!");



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