package DAO;

import Model.Ban;
import KN_CSDL.KetNoi;

import java.sql.*;
import java.util.*;

public class BanDAO {

    public List<Ban> getAllBan() {
        List<Ban> list = new ArrayList<>();
        try (Connection con = KetNoi.getConnection()) {
            String sql = "SELECT * FROM Ban ORDER BY soBan";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int soBan = rs.getInt("soBan");
                String trangThai = rs.getString("trangThai");
                list.add(new Ban(soBan, trangThai));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void setTrangThaiBan(int soBan, String trangThai) {
        try (Connection con = KetNoi.getConnection()) {
            String sql = "UPDATE Ban SET trangThai = ? WHERE soBan = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, trangThai);
            ps.setInt(2, soBan);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
