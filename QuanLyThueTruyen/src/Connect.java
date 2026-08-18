/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
import java.sql.*;
/**
 *
 * @author Chuong Ke
 */
public class Connect {
    private Connection con;

    public Connect() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        this.con = DriverManager.getConnection("jdbc:mysql://localhost:3306/quan_ly_thue_truyen" , "root" , "");
    }
    
    public Connection getConnection(){
        return con;
    }
    public ResultSet GetData(String query) {
        Connection conn = getConnection();
        if (conn == null) return null;

        try {
            Statement stm = conn.createStatement();
            return stm.executeQuery(query);
        } catch (SQLException ex) {
            ex.printStackTrace();
            return null;
        }
    }
}

