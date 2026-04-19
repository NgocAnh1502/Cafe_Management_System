package Servlet;

import DAO.KhoHangDAO;
import DAO.HoaDonNhapDAO;
import Model.KhoHang;
import Model.HoaDonNhap;
import KN_CSDL.KetNoi;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

@WebServlet("/InventoryServlet")
public class InventoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try (Connection conn = KetNoi.getConnection()) {
            KhoHangDAO khoHangDAO = new KhoHangDAO(conn);
            HoaDonNhapDAO hoaDonNhapDAO = new HoaDonNhapDAO(conn);

            switch (action) {
                case "list":
                    List<KhoHang> danhSachKho = khoHangDAO.getAll();
                    request.setAttribute("dsKho", danhSachKho);
                    request.getRequestDispatcher("khohang.jsp").forward(request, response);
                    break;

                case "needImport":
                    List<KhoHang> danhSachCanNhap = khoHangDAO.getItemsNeedImport();
                    request.setAttribute("dsKho", danhSachCanNhap);
                    request.setAttribute("showImportForm", true);
                    request.getRequestDispatcher("khohang.jsp").forward(request, response);
                    break;

                case "edit":
                    int maHangCanSua = Integer.parseInt(request.getParameter("maHang"));
                    KhoHang khoHangCanSua = khoHangDAO.getKhoHangById(maHangCanSua);
                    request.setAttribute("khoHang", khoHangCanSua);
                    request.getRequestDispatcher("edit_khohang.jsp").forward(request, response);
                    break;

                case "delete":
                    int maHangCanXoa = Integer.parseInt(request.getParameter("maHang"));
                    khoHangDAO.deleteKhoHang(maHangCanXoa);
                    request.getSession().setAttribute("message", "Xóa mặt hàng thành công!");
                    response.sendRedirect("InventoryServlet?action=list");
                    break;

                case "importHistory":
                    List<HoaDonNhap> danhSachHoaDon = hoaDonNhapDAO.getAllHoaDonNhap();
                    request.setAttribute("dsHoaDon", danhSachHoaDon);
                    request.getRequestDispatcher("lichsunhap.jsp").forward(request, response);
                    break;

                default:
                    response.sendRedirect("InventoryServlet?action=list");
                    break;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi truy vấn dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("InventoryServlet?action=list");
            return;
        }

        try (Connection conn = KetNoi.getConnection()) {
            KhoHangDAO khoHangDAO = new KhoHangDAO(conn);
            HoaDonNhapDAO hoaDonNhapDAO = new HoaDonNhapDAO(conn);

            switch (action) {
                case "add":
                    KhoHang khoHangMoi = new KhoHang();
                    khoHangMoi.setTenHang(request.getParameter("tenHang"));
                    khoHangMoi.setSoLuong(Integer.parseInt(request.getParameter("soLuong")));
                    khoHangMoi.setDonVi(request.getParameter("donVi"));
                    khoHangMoi.setDonGia(Double.parseDouble(request.getParameter("donGia")));
                    khoHangMoi.setGhiChu(request.getParameter("ghiChu"));
                    khoHangMoi.updateTrangThai();
                    khoHangDAO.addKhoHang(khoHangMoi);
                    request.getSession().setAttribute("message", "Thêm mặt hàng mới thành công!");
                    response.sendRedirect("InventoryServlet?action=list");
                    break;

                case "update":
                    KhoHang khoHangCapNhat = new KhoHang();
                    khoHangCapNhat.setMaHang(Integer.parseInt(request.getParameter("maHang")));
                    khoHangCapNhat.setTenHang(request.getParameter("tenHang"));
                    khoHangCapNhat.setSoLuong(Integer.parseInt(request.getParameter("soLuong")));
                    khoHangCapNhat.setDonVi(request.getParameter("donVi"));
                    khoHangCapNhat.setDonGia(Double.parseDouble(request.getParameter("donGia")));
                    khoHangCapNhat.setGhiChu(request.getParameter("ghiChu"));
                    khoHangCapNhat.updateTrangThai();
                    khoHangDAO.updateKhoHang(khoHangCapNhat);
                    request.getSession().setAttribute("message", "Cập nhật mặt hàng thành công!");
                    response.sendRedirect("InventoryServlet?action=list");
                    break;

                case "import":
                    String[] danhSachMaHang = request.getParameterValues("maHang");
                    
                    if (danhSachMaHang == null || danhSachMaHang.length == 0) {
                        request.getSession().setAttribute("message", "Đã nhập đầy đủ.");
                        response.sendRedirect("InventoryServlet?action=needImport");
                        return;
                    }
                    
                    String[] danhSachSoLuong = request.getParameterValues("soLuong");
                    String[] danhSachDonGia = request.getParameterValues("donGia");
                    String tenNguoiNhap = (String) request.getSession().getAttribute("username");

                    for (int i = 0; i < danhSachMaHang.length; i++) {
                        int maHang = Integer.parseInt(danhSachMaHang[i]);
                        int soLuongNhap = Integer.parseInt(danhSachSoLuong[i]);
                        double donGiaNhap = Double.parseDouble(danhSachDonGia[i]);

                        KhoHang hang = khoHangDAO.getKhoHangById(maHang);

                        HoaDonNhap hoaDon = new HoaDonNhap();
                        hoaDon.setMaHang(maHang);
                        hoaDon.setTenHang(hang.getTenHang());
                        hoaDon.setSoLuongNhap(soLuongNhap);
                        hoaDon.setDonVi(hang.getDonVi());
                        hoaDon.setDonGiaNhap(donGiaNhap);
                        hoaDon.calculateThanhTien();
                        hoaDon.setNgayNhap(new Date());
                        hoaDon.setNguoiNhap(tenNguoiNhap);

                        hoaDonNhapDAO.createHoaDonNhap(hoaDon);

                        hang.setSoLuong(hang.getSoLuong() + soLuongNhap);
                        hang.updateTrangThai();
                        khoHangDAO.updateKhoHang(hang);
                    }

                    request.getSession().setAttribute("message", "Nhập hàng thành công!");
                    response.sendRedirect("InventoryServlet?action=list");
                    break;

                default:
                    response.sendRedirect("InventoryServlet?action=list");
                    break;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi cập nhật dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            request.setAttribute("error", "Dữ liệu nhập vào không hợp lệ: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}