package DAO;

import Model.KhachHang;
import java.sql.*;

public class KhachHangDAO {
    private Connection conn;

    public KhachHangDAO(Connection conn) {
        this.conn = conn;
    }

    public void themKhachHang(KhachHang kh) throws SQLException {
        String sql = "INSERT INTO khachhang (tenKH, sdt, vip) VALUES (?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, kh.getTenKH());
        stmt.setString(2, kh.getSdt());
        stmt.setBoolean(3, kh.isVip());
        stmt.executeUpdate();
    }

    public KhachHang timTheoSDT(String sdt) throws SQLException {
        String sql = "SELECT * FROM khachhang WHERE sdt = ?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, sdt);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            KhachHang kh = new KhachHang();
            kh.setMaKH(rs.getInt("maKH"));
            kh.setTenKH(rs.getString("tenKH"));
            kh.setSdt(rs.getString("sdt"));
            kh.setVip(rs.getBoolean("vip"));
            return kh;
        }
        return null;
    }
}
