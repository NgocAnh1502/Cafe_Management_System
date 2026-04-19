package DAO;

import Model.HoaDonNhap;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HoaDonNhapDAO {
    private Connection connection;

    public HoaDonNhapDAO(Connection connection) {
        this.connection = connection;
    }

    public boolean createHoaDonNhap(HoaDonNhap hoaDonNhap) throws SQLException {
        String sql = "INSERT INTO HoaDonNhap (MaHang, TenHang, SoLuongNhap, DonVi, DonGiaNhap, ThanhTien, NgayNhap, NguoiNhap) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, hoaDonNhap.getMaHang());
            stmt.setString(2, hoaDonNhap.getTenHang());
            stmt.setInt(3, hoaDonNhap.getSoLuongNhap());
            stmt.setString(4, hoaDonNhap.getDonVi());
            stmt.setDouble(5, hoaDonNhap.getDonGiaNhap());
            stmt.setDouble(6, hoaDonNhap.getThanhTien());
            stmt.setTimestamp(7, new Timestamp(hoaDonNhap.getNgayNhap().getTime()));
            stmt.setString(8, hoaDonNhap.getNguoiNhap());

            return stmt.executeUpdate() > 0;
        }
    }

    public List<HoaDonNhap> getAllHoaDonNhap() throws SQLException {
        List<HoaDonNhap> dsHoaDon = new ArrayList<>();
        String sql = "SELECT * FROM HoaDonNhap ORDER BY NgayNhap DESC";

        try (PreparedStatement stmt = connection.prepareStatement(sql); 
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                HoaDonNhap hoaDon = new HoaDonNhap();
                hoaDon.setMaHoaDon(rs.getInt("MaHoaDon"));
                hoaDon.setMaHang(rs.getInt("MaHang"));
                hoaDon.setTenHang(rs.getString("TenHang"));
                hoaDon.setSoLuongNhap(rs.getInt("SoLuongNhap"));
                hoaDon.setDonVi(rs.getString("DonVi"));
                hoaDon.setDonGiaNhap(rs.getDouble("DonGiaNhap"));
                hoaDon.setThanhTien(rs.getDouble("ThanhTien"));
                hoaDon.setNgayNhap(rs.getTimestamp("NgayNhap"));
                hoaDon.setNguoiNhap(rs.getString("NguoiNhap"));
                dsHoaDon.add(hoaDon);
            }
        }

        return dsHoaDon;
    }   

    public List<HoaDonNhap> getHoaDonNhapByDateRange(Date fromDate, Date toDate) throws SQLException {
        List<HoaDonNhap> dsHoaDon = new ArrayList<>();
        String sql = "SELECT * FROM HoaDonNhap WHERE NgayNhap BETWEEN ? AND ? ORDER BY NgayNhap DESC";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setTimestamp(1, new Timestamp(fromDate.getTime()));
            stmt.setTimestamp(2, new Timestamp(toDate.getTime()));

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    HoaDonNhap hoaDon = new HoaDonNhap();
                    hoaDon.setMaHoaDon(rs.getInt("MaHoaDon"));
                    hoaDon.setMaHang(rs.getInt("MaHang"));
                    hoaDon.setTenHang(rs.getString("TenHang"));
                    hoaDon.setSoLuongNhap(rs.getInt("SoLuongNhap"));
                    hoaDon.setDonVi(rs.getString("DonVi"));
                    hoaDon.setDonGiaNhap(rs.getDouble("DonGiaNhap"));
                    hoaDon.setThanhTien(rs.getDouble("ThanhTien"));
                    hoaDon.setNgayNhap(rs.getTimestamp("NgayNhap"));
                    hoaDon.setNguoiNhap(rs.getString("NguoiNhap"));
                    dsHoaDon.add(hoaDon);
                }
            }
        }

        return dsHoaDon;
    }
}
