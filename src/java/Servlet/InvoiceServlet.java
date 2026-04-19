package Servlet;

import KN_CSDL.KetNoi;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/InvoiceServlet")
public class InvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (Connection conn = KetNoi.getConnection()) {

            String sql = "SELECT hd.soBan, hd.tenMon, SUM(hd.soLuong) AS soLuong, "
                    + "SUM(hd.giaTien) AS tongTien, nv.tenNV, kh.tenKH "
                    + "FROM hoadon hd "
                    + "LEFT JOIN nhanvien nv ON hd.maNV = nv.maNV "
                    + "LEFT JOIN khachhang kh ON hd.maKH = kh.maKH "
                    + "GROUP BY hd.soBan, hd.tenMon, nv.tenNV, kh.tenKH";

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            Map<Integer, List<String[]>> hoaDonTheoBan = new LinkedHashMap<>();
            while (rs.next()) {
                int soBan = rs.getInt("soBan");
                String tenMon = rs.getString("tenMon");
                int sl = rs.getInt("soLuong");
                double tongTien = rs.getDouble("tongTien");
                String tenNhanVien = rs.getString("tenNV");
                String tenKhachHang = rs.getString("tenKH");

                if (tenKhachHang == null) {
                    tenKhachHang = "Khách lẻ";
                }

                hoaDonTheoBan
                        .computeIfAbsent(soBan, k -> new ArrayList<>())
                        .add(new String[]{
                    tenMon,
                    String.valueOf(sl),
                    String.format("%.0f", tongTien),
                    tenNhanVien,
                    tenKhachHang
                });
            }

            request.setAttribute("hoaDonTheoBan", hoaDonTheoBan);
            request.getRequestDispatcher("invoice.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}