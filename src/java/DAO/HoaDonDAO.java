package DAO;

import Model.HoaDon;
import java.sql.*;

public class HoaDonDAO {

    private Connection conn;

    public HoaDonDAO(Connection conn) {
        this.conn = conn;
    }

    public void themHoaDon(HoaDon hd) throws SQLException {
        String sql = "INSERT INTO hoadon (soBan, tenKH, sdt, vip, tenNV, tongTien, giamGia, thanhToan) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, hd.getSoBan());
        stmt.setString(2, hd.getTenKH());
        stmt.setString(3, hd.getSdt());
        stmt.setBoolean(4, hd.isVip());
        stmt.setString(5, hd.getTenNV());
        stmt.setDouble(6, hd.getTongTien());
        stmt.setDouble(7, hd.getGiamGia());
        stmt.setDouble(8, hd.getThanhToan());
        stmt.executeUpdate();
    }
}
