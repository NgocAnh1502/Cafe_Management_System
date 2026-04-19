package Servlet;

import DAO.BanDAO;
import DAO.MenuDAO;
import Model.Menu;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int soBan = Integer.parseInt(request.getParameter("ban"));

            // Đổi trạng thái bàn thành "Đầy"
            BanDAO dao = new BanDAO();
            dao.setTrangThaiBan(soBan, "Đầy");

            Connection conn = KN_CSDL.KetNoi.getConnection();
            MenuDAO menuDAO = new MenuDAO(conn);

            List<Menu> dsMenu = menuDAO.getAllMenu();
            List<String[]> lichSu = getLichSuOrder(conn, soBan);

            // Tính tổng tiền lịch sử order
            double tongTien = 0;
            for (String[] item : lichSu) {
                double tienMon = Double.parseDouble(item[2]);
                tongTien += tienMon;
            }

            // Xác định khách hàng VIP từ lịch sử order
            boolean isVip = false;
            double tongTienSauGiam = tongTien;
            
            // Kiểm tra xem bàn này có khách VIP không
            int maKH = getMaKHFromBan(conn, soBan);
            if (maKH != -1) {
                isVip = isKhachVip(conn, maKH);
                if (isVip) {
                    // Áp dụng giảm giá 10% cho VIP
                    double giamGia = tongTien * 0.1;
                    tongTienSauGiam = tongTien - giamGia;
                }
            }

            request.setAttribute("soBan", soBan);
            request.setAttribute("dsMenu", dsMenu);
            request.setAttribute("lichSuOrder", lichSu);
            request.setAttribute("tongTien", tongTien);
            request.setAttribute("tongTienSauGiam", tongTienSauGiam);
            request.setAttribute("isVip", isVip);

            RequestDispatcher rd = request.getRequestDispatcher("order.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("TableStatusServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        try {
            int soBan = Integer.parseInt(request.getParameter("soBan"));

            // Lấy session
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("tenNV") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String tenNV = (String) session.getAttribute("tenNV");

            Connection conn = KN_CSDL.KetNoi.getConnection();

            // Lấy mã nhân viên từ tên
            int maNV = 0;
            PreparedStatement psNV = conn.prepareStatement("SELECT maNV FROM nhanvien WHERE tenNV = ?");
            psNV.setString(1, tenNV);
            ResultSet rsNV = psNV.executeQuery();
            if (rsNV.next()) {
                maNV = rsNV.getInt("maNV");
            } else {
                throw new Exception("Không tìm thấy mã nhân viên tương ứng với tên: " + tenNV);
            }

            // Lấy thông tin khách hàng
            String tenKH = request.getParameter("tenKH");
            String soDienThoai = request.getParameter("sdtKH");
            String vipRaw = request.getParameter("vip");
            int vip = (vipRaw != null && (vipRaw.equals("1") || vipRaw.equals("true"))) ? 1 : 0;

            int maKH = 0;
            PreparedStatement checkPs = conn.prepareStatement("SELECT maKH FROM khachhang WHERE soDienThoai = ?");
            checkPs.setString(1, soDienThoai);
            ResultSet rs = checkPs.executeQuery();
            if (rs.next()) {
                maKH = rs.getInt("maKH");
                // Cập nhật trạng thái VIP nếu có thay đổi
                PreparedStatement updateVip = conn.prepareStatement("UPDATE khachhang SET vip = ? WHERE maKH = ?");
                updateVip.setInt(1, vip);
                updateVip.setInt(2, maKH);
                updateVip.executeUpdate();
            } else {
                PreparedStatement psKH = conn.prepareStatement(
                        "INSERT INTO khachhang (tenKH, soDienThoai, vip) VALUES (?, ?, ?)",
                        Statement.RETURN_GENERATED_KEYS);
                psKH.setString(1, tenKH);
                psKH.setString(2, soDienThoai);
                psKH.setInt(3, vip);
                psKH.executeUpdate();
                ResultSet rsKH = psKH.getGeneratedKeys();
                if (rsKH.next()) {
                    maKH = rsKH.getInt(1);
                }
            }

            // Gọi món
           MenuDAO menuDAO = new MenuDAO(conn);
            List<Menu> dsMenu = menuDAO.getAllMenu();
            
            boolean isVip = (vip == 1);
            
            for (Menu item : dsMenu) {
                int maMon = item.getMaMon();
                String tenMon = request.getParameter("tenMon_" + maMon);
                String giaStr = request.getParameter("gia_" + maMon);
                String slStr = request.getParameter("soluong_" + maMon);

                if (slStr != null && !slStr.isEmpty()) {
                    int soLuong = Integer.parseInt(slStr);
                    double gia = Double.parseDouble(giaStr);

                    if (soLuong > 0) {
                        double thanhTien = gia * soLuong;

                        if (isVip) {
                            thanhTien = thanhTien * 0.9;
                        }
                        PreparedStatement ps = conn.prepareStatement(
                                "INSERT INTO hoadon (maKH, tenMon, soLuong, giaTien, soBan, maNV) VALUES (?, ?, ?, ?, ?, ?)");
                        ps.setInt(1, maKH);
                        ps.setString(2, tenMon);
                        ps.setInt(3, soLuong);
                        ps.setDouble(4, thanhTien);
                        ps.setInt(5, soBan);
                        ps.setInt(6, maNV);
                        ps.executeUpdate();
                    }
                }
            }

            // Load lại lịch sử gọi món
            List<String[]> lichSu = getLichSuOrder(conn, soBan);

            // Tính tổng tiền
            double tongTien = 0;
            for (String[] item : lichSu) {
                double tienMon = Double.parseDouble(item[2]);
                tongTien += tienMon;
            }

           
            double tongTienSauGiam = isVip ? tongTien * 0.9 : tongTien;

            request.setAttribute("soBan", soBan);
            request.setAttribute("dsMenu", dsMenu);
            request.setAttribute("lichSuOrder", lichSu);
            request.setAttribute("tongTien", tongTien);
            request.setAttribute("tongTienSauGiam", tongTienSauGiam);
            request.setAttribute("isVip", isVip);

            RequestDispatcher rd = request.getRequestDispatcher("order.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("order.jsp?error=1");
        }
    }

    // Lấy lịch sử order của 1 bàn
    private List<String[]> getLichSuOrder(Connection conn, int soBan) throws SQLException {
        List<String[]> result = new ArrayList<>();
        String sql = "SELECT tenMon, SUM(soLuong) as tongSoLuong, SUM(giaTien) as tongTien "
                + "FROM hoadon WHERE soBan = ? GROUP BY tenMon";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, soBan);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            String tenMon = rs.getString("tenMon");
            int sl = rs.getInt("tongSoLuong");
            double gia = rs.getDouble("tongTien");
            result.add(new String[]{tenMon, String.valueOf(sl), String.format("%.0f", gia)});
        }
        return result;
    }

    //Lấy mã KH từ bàn
    private int getMaKHFromBan(Connection conn, int soBan) throws SQLException {
        String sql = "SELECT maKH FROM hoadon WHERE soBan = ? LIMIT 1";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, soBan);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("maKH");
        }
        return -1;
    }

    //Kiểm tra khách VIP
    private boolean isKhachVip(Connection conn, int maKH) throws SQLException {
        String sql = "SELECT vip FROM khachhang WHERE maKH = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, maKH);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("vip") == 1;
        }
        return false;
    }
}