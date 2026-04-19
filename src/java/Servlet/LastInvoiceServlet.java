package Servlet;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.RequestDispatcher;
import Model.Invoice;
import KN_CSDL.KetNoi;

@WebServlet("/LastInvoiceServlet")
public class LastInvoiceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        List<Invoice> invoiceList = new ArrayList<>();
        try (Connection conn = KetNoi.getConnection()) {
            String sql = "SELECT * FROM lichsuthanhtoan ORDER BY id DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Invoice invoice = new Invoice();
                invoice.setId(rs.getInt("id"));
                invoice.setTenKhachHang(rs.getString("tenKhachHang"));
                invoice.setTenNhanVien(rs.getString("tenNhanVien"));
                invoice.setSoBan(rs.getInt("soBan"));
                invoice.setTenMon(rs.getString("tenMon"));
                invoice.setSoLuong(rs.getInt("soLuong"));
                invoice.setGiaTien(rs.getInt("giaTien"));
                invoice.setTongTien(rs.getInt("tongTien"));
                invoice.setNgayThanhToan(rs.getTimestamp("ngayThanhToan"));
                invoiceList.add(invoice);
            }

            request.setAttribute("invoiceList", invoiceList);
            RequestDispatcher dispatcher = request.getRequestDispatcher("lastinvoice.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
