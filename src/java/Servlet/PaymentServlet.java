package Servlet;

import DAO.BanDAO;
import KN_CSDL.KetNoi;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int soBan = Integer.parseInt(request.getParameter("soBan"));
            Connection conn = KetNoi.getConnection();
            String sql = "SELECT tenMon, SUM(soLuong) AS soLuong, SUM(giaTien) AS tongTien "
                    + "FROM hoadon WHERE soBan = ? GROUP BY tenMon";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, soBan);
            ResultSet rs = ps.executeQuery();
            List<String[]> hoaDon = new ArrayList<>();
            while (rs.next()) {
                hoaDon.add(new String[]{
                    rs.getString("tenMon"),
                    String.valueOf(rs.getInt("soLuong")),
                    String.format("%.0f", rs.getDouble("tongTien"))
                });
            }

            request.setAttribute("soBan", soBan);
            request.setAttribute("hoaDon", hoaDon);
            request.getRequestDispatcher("payment.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("InvoiceServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        int soBan = Integer.parseInt(request.getParameter("soBan"));
        try (Connection conn = KetNoi.getConnection()) {
            if ("xoaHoaDon".equals(action)) {
                // Xóa hóa đơn
                PreparedStatement ps = conn.prepareStatement("DELETE FROM hoadon WHERE soBan = ?");
                ps.setInt(1, soBan);
                int rowsDeleted = ps.executeUpdate();
                if (rowsDeleted > 0) {
                    // Cập nhật trạng thái bàn
                    new BanDAO().setTrangThaiBan(soBan, "trống");
                    request.setAttribute("successMessage", "✅ Đã xóa hóa đơn và cập nhật trạng thái bàn.");
                } else {
                    request.setAttribute("errorMessage", "⚠️ Không có hóa đơn để xóa.");
                }
                // Hiển thị lại trang payment.jsp
                doGet(request, response);
                return;
            }
            if ("thanhToan".equals(action)) {
                int maHoaDon = Integer.parseInt(request.getParameter("maHoaDon"));
                // 1. Kiểm tra mã hóa đơn trùng
                PreparedStatement check = conn.prepareStatement("SELECT id FROM lichsuthanhtoan WHERE id = ?");
                check.setInt(1, maHoaDon);
                ResultSet rs = check.executeQuery();
                if (rs.next()) {
                    request.setAttribute("errorMessage", "⚠️ Mã hóa đơn đã tồn tại.");
                    doGet(request, response);
                    return;
                }
                // 2. Tính tổng tiền
                PreparedStatement psTong = conn.prepareStatement("SELECT SUM(soLuong * giaTien) FROM hoadon WHERE soBan = ?");
                psTong.setInt(1, soBan);
                ResultSet rsTong = psTong.executeQuery();
                double tongTien = rsTong.next() && rsTong.getObject(1) != null ? rsTong.getDouble(1) : 0;
                // 3. Thêm vào bảng lịch sử thanh toán
                String insert = "INSERT INTO lichsuthanhtoan (id, soBan, tenMon, soLuong, giaTien, tenKhachHang, tenNhanVien, tongTien, ngayThanhToan) "
                        + "SELECT ?, h.soBan, h.tenMon, h.soLuong, h.giaTien, k.tenKH, n.tenNV, ?, ? "
                        + "FROM hoadon h JOIN khachhang k ON h.maKH = k.maKH JOIN nhanvien n ON h.maNV = n.maNV WHERE h.soBan = ?";
                PreparedStatement ps = conn.prepareStatement(insert);
                ps.setInt(1, maHoaDon);
                ps.setDouble(2, tongTien);
                ps.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
                ps.setInt(4, soBan);
                ps.executeUpdate();

                // 4. Xóa hóa đơn sau khi thanh toán
                PreparedStatement delete = conn.prepareStatement("DELETE FROM hoadon WHERE soBan = ?");
                delete.setInt(1, soBan);
                delete.executeUpdate();

                // 5. Cập nhật trạng thái bàn
                new BanDAO().setTrangThaiBan(soBan, "trống");

                request.setAttribute("successMessage", "✅ Thanh toán thành công.");
                doGet(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "❌ Lỗi trong quá trình xử lý.");
            doGet(request, response);
        }
    }
}
