package Servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/ThongKeServlet")
public class ThongKeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        double tongThu = 0, tongChi = 0;
        List<Map<String, Object>> topMonAn = new ArrayList<>();
        List<Map<String, Object>> danhSachNhanVien = new ArrayList<>();

        String rangeStr = request.getParameter("range");
        int range = 30;
        try {
            if (rangeStr != null) {
                range = Integer.parseInt(rangeStr);
            }
        } catch (NumberFormatException e) {
            range = 30;
        }

        try (Connection conn = KN_CSDL.KetNoi.getConnection()) {

            // Tổng thu
            String sqlThu = "SELECT SUM(giaTien * soLuong) AS tongThu " +
                            "FROM lichsuthanhtoan " +
                            "WHERE ngayThanhToan >= CURDATE() - INTERVAL ? DAY";
            try (PreparedStatement psThu = conn.prepareStatement(sqlThu)) {
                psThu.setInt(1, range);
                try (ResultSet rsThu = psThu.executeQuery()) {
                    if (rsThu.next()) {
                        tongThu = rsThu.getDouble("tongThu");
                    }
                }
            }

            // Tổng chi
            String sqlChi = "SELECT SUM(ThanhTien) AS tongChi " +
                            "FROM hoadonnhap " +
                            "WHERE ngayNhap >= CURDATE() - INTERVAL ? DAY";
            try (PreparedStatement psChi = conn.prepareStatement(sqlChi)) {
                psChi.setInt(1, range);
                try (ResultSet rsChi = psChi.executeQuery()) {
                    if (rsChi.next()) {
                        tongChi = rsChi.getDouble("tongChi");
                    }
                }
            }

            // Top 5 món ăn
            String sqlTop = "SELECT tenMon, SUM(giaTien * soLuong) AS tongTien, MAX(ngayThanhToan) AS thoiGian " +
                            "FROM lichsuthanhtoan " +
                            "WHERE ngayThanhToan >= CURDATE() - INTERVAL ? DAY " +
                            "GROUP BY tenMon " +
                            "ORDER BY tongTien DESC " +
                            "LIMIT 5";
            try (PreparedStatement psTop = conn.prepareStatement(sqlTop)) {
                psTop.setInt(1, range);
                try (ResultSet rsTop = psTop.executeQuery()) {
                    while (rsTop.next()) {
                        Map<String, Object> mon = new HashMap<>();
                        mon.put("tenMon", rsTop.getString("tenMon"));
                        mon.put("tongTien", rsTop.getDouble("tongTien"));
                        mon.put("thoiGian", rsTop.getTimestamp("thoiGian"));
                        topMonAn.add(mon);
                    }
                }
            }

          // thống kê nhân viên:
String sqlNV = "SELECT " +
              "    tenNhanVien, " +
              "    COUNT(*) AS soDon, " +
              "    SUM(giaTien * soLuong) AS doanhThu, " +
              "    ROUND(COUNT(*) * 0.2 + SUM(giaTien * soLuong) * 0.00001, 1) AS danhGia " +
              "FROM lichsuthanhtoan " +
              "WHERE ngayThanhToan >= CURDATE() - INTERVAL ? DAY " +
              "GROUP BY tenNhanVien " +
              "ORDER BY doanhThu DESC";

try (PreparedStatement psNV = conn.prepareStatement(sqlNV)) {
    psNV.setInt(1, range);
    try (ResultSet rsNV = psNV.executeQuery()) {
        while (rsNV.next()) {
            Map<String, Object> nv = new HashMap<>();
            nv.put("tenNhanVien", rsNV.getString("tenNhanVien"));
            nv.put("soDon", rsNV.getInt("soDon"));
            nv.put("doanhThu", rsNV.getDouble("doanhThu"));
            
            // Tính điểm đánh giá tạm thời nếu không có bảng danhgia
            double danhGia = rsNV.getDouble("danhGia");
            if (danhGia > 5) danhGia = 5; // Giới hạn tối đa 5 sao
            nv.put("danhGia", danhGia);
            
            danhSachNhanVien.add(nv);
        }
    }
}
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("tongThu", tongThu);
        request.setAttribute("tongChi", tongChi);
        request.setAttribute("topMonAn", topMonAn);
        request.setAttribute("danhSachNhanVien", danhSachNhanVien);
        request.getRequestDispatcher("thongke.jsp").forward(request, response);
    }
}