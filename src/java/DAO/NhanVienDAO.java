package DAO;

import Model.NhanVien;
import java.sql.*;
import java.util.*;

public class NhanVienDAO {

    private Connection conn;

    public NhanVienDAO(Connection conn) {
        this.conn = conn;
    }

    public List<NhanVien> getAllNhanVien() throws SQLException {
        List<NhanVien> list = new ArrayList<>();
        String sql = "SELECT * FROM nhanvien";
        try (PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                NhanVien nv = new NhanVien();
                nv.setMaNV(rs.getInt("maNV"));
                nv.setTenNV(rs.getString("tenNV"));
                nv.setSdt(rs.getString("sdt"));
                nv.setGioiTinh(rs.getString("gioiTinh"));
                nv.setDiaChi(rs.getString("diaChi"));
                nv.setViTri(rs.getString("viTri"));
                nv.setLuongCoBan(rs.getDouble("luongCoBan")); // ➕
                list.add(nv);
            }
        }
        return list;
    }

    public void insertNhanVien(NhanVien nv, String tenDangNhap, String matKhau, String quyenTruyCap) throws SQLException {
        String insertNV = "INSERT INTO nhanvien (tenNV, sdt, gioiTinh, diaChi, viTri, luongCoBan) VALUES (?, ?, ?, ?, ?, ?)";
        String insertTK = "INSERT INTO taikhoan (tenDangNhap, matKhau, quyenTruyCap, maNV) VALUES (?, ?, ?, ?)";
        conn.setAutoCommit(false);
        try {
            PreparedStatement stmt = conn.prepareStatement(insertNV, Statement.RETURN_GENERATED_KEYS);
            stmt.setString(1, nv.getTenNV());
            stmt.setString(2, nv.getSdt());
            stmt.setString(3, nv.getGioiTinh());
            stmt.setString(4, nv.getDiaChi());
            stmt.setString(5, nv.getViTri());
            stmt.setDouble(6, nv.getLuongCoBan()); // ➕
            stmt.executeUpdate();

            ResultSet rs = stmt.getGeneratedKeys();
            if (rs.next()) {
                int newMaNV = rs.getInt(1);
                PreparedStatement stmtTK = conn.prepareStatement(insertTK);
                stmtTK.setString(1, tenDangNhap);
                stmtTK.setString(2, matKhau);
                stmtTK.setString(3, quyenTruyCap);
                stmtTK.setInt(4, newMaNV);
                stmtTK.executeUpdate();
            }
            conn.commit();
        } catch (SQLException ex) {
            conn.rollback();
            throw ex;
        } finally {
            conn.setAutoCommit(true);
        }
    }

    public void updateNhanVien(NhanVien nv) throws SQLException {
        String sql = "UPDATE nhanvien SET tenNV=?, sdt=?, gioiTinh=?, diaChi=?, viTri=?, luongCoBan=? WHERE maNV=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, nv.getTenNV());
            stmt.setString(2, nv.getSdt());
            stmt.setString(3, nv.getGioiTinh());
            stmt.setString(4, nv.getDiaChi());
            stmt.setString(5, nv.getViTri());
            stmt.setDouble(6, nv.getLuongCoBan()); // ➕
            stmt.setInt(7, nv.getMaNV());
            stmt.executeUpdate();
        }
    }

    public NhanVien getNhanVienById(int maNV) throws SQLException {
        String sql = "SELECT * FROM nhanvien WHERE maNV=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, maNV);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                NhanVien nv = new NhanVien();
                nv.setMaNV(rs.getInt("maNV"));
                nv.setTenNV(rs.getString("tenNV"));
                nv.setSdt(rs.getString("sdt"));
                nv.setGioiTinh(rs.getString("gioiTinh"));
                nv.setDiaChi(rs.getString("diaChi"));
                nv.setViTri(rs.getString("viTri"));
                nv.setLuongCoBan(rs.getDouble("luongCoBan")); // ➕
                return nv;
            }
        }
        return null;
    }

    public void deleteNhanVien(int maNV) throws SQLException {
        String sqlTK = "DELETE FROM taikhoan WHERE maNV=?";
        String sqlNV = "DELETE FROM nhanvien WHERE maNV=?";
        conn.setAutoCommit(false);
        try {
            PreparedStatement stmt1 = conn.prepareStatement(sqlTK);
            stmt1.setInt(1, maNV);
            stmt1.executeUpdate();
            PreparedStatement stmt2 = conn.prepareStatement(sqlNV);
            stmt2.setInt(1, maNV);
            stmt2.executeUpdate();
            conn.commit();
        } catch (SQLException ex) {
            conn.rollback();
            throw ex;
        } finally {
            conn.setAutoCommit(true);
        }
    }
}
