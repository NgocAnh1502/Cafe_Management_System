package DAO;

import Model.KhoHang;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class KhoHangDAO {

    private Connection connection;

    public KhoHangDAO(Connection connection) {
        this.connection = connection;
    }

    public List<KhoHang> getAll() throws SQLException {
        List<KhoHang> dsKho = new ArrayList<>();
        String sql = "SELECT * FROM KhoHang ORDER BY TenHang";

        try (PreparedStatement stmt = connection.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                KhoHang khoHang = new KhoHang();
                khoHang.setMaHang(rs.getInt("MaHang"));
                khoHang.setTenHang(rs.getString("TenHang"));
                khoHang.setSoLuong(rs.getInt("SoLuong"));
                khoHang.setDonVi(rs.getString("DonVi"));
                khoHang.setDonGia(rs.getDouble("DonGia"));
                khoHang.setTrangThai(rs.getString("TrangThai"));
                khoHang.setGhiChu(rs.getString("GhiChu"));
                dsKho.add(khoHang);
            }
        }
        return dsKho;
    }

    public List<KhoHang> getItemsNeedImport() throws SQLException {
        List<KhoHang> dsKho = new ArrayList<>();
        String sql = "SELECT * FROM KhoHang WHERE TrangThai IN ('Cần nhập', 'Sắp hết') ORDER BY SoLuong";

        try (PreparedStatement stmt = connection.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                KhoHang khoHang = new KhoHang();
                khoHang.setMaHang(rs.getInt("MaHang"));
                khoHang.setTenHang(rs.getString("TenHang"));
                khoHang.setSoLuong(rs.getInt("SoLuong"));
                khoHang.setDonVi(rs.getString("DonVi"));
                khoHang.setDonGia(rs.getDouble("DonGia"));
                khoHang.setTrangThai(rs.getString("TrangThai"));
                khoHang.setGhiChu(rs.getString("GhiChu"));
                dsKho.add(khoHang);
            }
        }
        return dsKho;
    }

    public boolean addKhoHang(KhoHang khoHang) throws SQLException {
        String sql = "INSERT INTO KhoHang (TenHang, SoLuong, DonVi, DonGia, TrangThai, GhiChu) VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, khoHang.getTenHang());
            stmt.setInt(2, khoHang.getSoLuong());
            stmt.setString(3, khoHang.getDonVi());
            stmt.setDouble(4, khoHang.getDonGia());
            stmt.setString(5, khoHang.getTrangThai());
            stmt.setString(6, khoHang.getGhiChu());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean updateKhoHang(KhoHang khoHang) throws SQLException {
        String sql = "UPDATE KhoHang SET TenHang=?, SoLuong=?, DonVi=?, DonGia=?, TrangThai=?, GhiChu=? WHERE MaHang=?";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, khoHang.getTenHang());
            stmt.setInt(2, khoHang.getSoLuong());
            stmt.setString(3, khoHang.getDonVi());
            stmt.setDouble(4, khoHang.getDonGia());
            stmt.setString(5, khoHang.getTrangThai());
            stmt.setString(6, khoHang.getGhiChu());
            stmt.setInt(7, khoHang.getMaHang());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean deleteKhoHang(int maHang) throws SQLException {
        String sql = "DELETE FROM KhoHang WHERE MaHang=?";

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, maHang);
            return stmt.executeUpdate() > 0;
        }
    }

    public KhoHang getKhoHangById(int maHang) throws SQLException {
        String sql = "SELECT * FROM KhoHang WHERE MaHang=?";
        KhoHang khoHang = null;

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, maHang);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    khoHang = new KhoHang();
                    khoHang.setMaHang(rs.getInt("MaHang"));
                    khoHang.setTenHang(rs.getString("TenHang"));
                    khoHang.setSoLuong(rs.getInt("SoLuong"));
                    khoHang.setDonVi(rs.getString("DonVi"));
                    khoHang.setDonGia(rs.getDouble("DonGia"));
                    khoHang.setTrangThai(rs.getString("TrangThai"));
                    khoHang.setGhiChu(rs.getString("GhiChu"));
                }
            }
        }
        return khoHang;
    }
}
