package DAO;

import Model.Menu;
import KN_CSDL.KetNoi;

import java.sql.*;
import java.util.*;

public class MenuDAO {

    private Connection conn;

    public MenuDAO() {
        try {
            this.conn = KetNoi.getConnection();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public MenuDAO(Connection conn) {
        this.conn = conn;
    }

    public List<Menu> getAllMenu() throws SQLException {
        List<Menu> list = new ArrayList<>();
        String sql = "SELECT * FROM menu";
        try (PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Menu m = new Menu();
                m.setMaMon(rs.getInt("maMon"));
                m.setTenMon(rs.getString("tenMon"));
                m.setGia(rs.getDouble("gia"));
                m.setHinhAnh(rs.getString("hinhAnh"));
                list.add(m);
            }
        }
        return list;
    }

    public void insertMenu(Menu m) throws SQLException {
        String sql = "INSERT INTO menu (tenMon, gia, hinhAnh) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, m.getTenMon());
            stmt.setDouble(2, m.getGia());
            stmt.setString(3, m.getHinhAnh());
            stmt.executeUpdate();
        }
    }

    public void deleteMenu(int maMon) throws SQLException {
        String sql = "DELETE FROM menu WHERE maMon = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, maMon);
            stmt.executeUpdate();
        }
    }

    public Menu getMenuById(int maMon) throws SQLException {
        String sql = "SELECT * FROM menu WHERE maMon = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, maMon);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Menu m = new Menu();
                    m.setMaMon(rs.getInt("maMon"));
                    m.setTenMon(rs.getString("tenMon"));
                    m.setGia(rs.getDouble("gia"));
                    m.setHinhAnh(rs.getString("hinhAnh"));
                    return m;
                }
            }
        }
        return null;
    }

    public void updateMenu(Menu m) throws SQLException {
        String sql = "UPDATE menu SET tenMon = ?, gia = ?, hinhAnh = ? WHERE maMon = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, m.getTenMon());
            stmt.setDouble(2, m.getGia());
            stmt.setString(3, m.getHinhAnh());
            stmt.setInt(4, m.getMaMon());
            stmt.executeUpdate();
        }
    }

    public void close() {
        try {
            if (conn != null && !conn.isClosed()) {
                conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
