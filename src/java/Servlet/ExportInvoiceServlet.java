package Servlet;

import KN_CSDL.KetNoi;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Model.Invoice;
import java.util.ArrayList;
import java.util.List;
import java.sql.*;
import java.util.*;
import java.io.OutputStream;
import org.apache.poi.xwpf.usermodel.ParagraphAlignment;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFRun;
import org.apache.poi.xwpf.usermodel.XWPFTable;
import org.apache.poi.xwpf.usermodel.XWPFTableRow;

@WebServlet("/ExportInvoiceServlet")
public class ExportInvoiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        String maHoaDonStr = request.getParameter("maHoaDon");
        if (maHoaDonStr == null) {
            response.getWriter().write("Thiếu mã hóa đơn.");
            return;
        }
        int maHoaDon;
        try {
            maHoaDon = Integer.parseInt(maHoaDonStr);
        } catch (NumberFormatException e) {
            response.getWriter().write("Mã hóa đơn không hợp lệ.");
            return;
        }
        List<Invoice> danhSach = new ArrayList<>();
        try (Connection conn = KetNoi.getConnection()) {
            String sql = "SELECT id, soBan, tenMon, soLuong, giaTien, "
                    + "soLuong * giaTien AS tongTien, ngayThanhToan, "
                    + "tenNhanVien, tenKhachHang "
                    + "FROM lichsuthanhtoan WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, maHoaDon);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Invoice invoice = new Invoice();
                invoice.setId(rs.getInt("id"));
                invoice.setSoBan(rs.getInt("soBan"));
                invoice.setTenMon(rs.getString("tenMon"));
                invoice.setSoLuong(rs.getInt("soLuong"));
                invoice.setGiaTien(rs.getInt("giaTien"));
                invoice.setTongTien(rs.getInt("tongTien"));
                invoice.setNgayThanhToan(rs.getTimestamp("ngayThanhToan"));
                invoice.setTenNhanVien(rs.getString("tenNhanVien"));
                invoice.setTenKhachHang(rs.getString("tenKhachHang"));
                danhSach.add(invoice);
            }
            if (danhSach.isEmpty()) {
                response.getWriter().write("Không tìm thấy hóa đơn.");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Lỗi truy xuất cơ sở dữ liệu.");
            return;
        }

        //Hoá đơn Word
        Invoice first = danhSach.get(0);
        XWPFDocument document = new XWPFDocument();
        XWPFParagraph title = document.createParagraph();
        title.setAlignment(ParagraphAlignment.CENTER);
        XWPFRun runTitle = title.createRun();
        runTitle.setText("HÓA ĐƠN THANH TOÁN");
        runTitle.setBold(true);
        runTitle.setFontSize(16);
        XWPFParagraph info = document.createParagraph();
        XWPFRun infoRun = info.createRun();
        infoRun.setText("Mã hóa đơn: " + first.getId());
        infoRun.addBreak();
        infoRun.setText("Khách hàng: " + first.getTenKhachHang());
        infoRun.addBreak();
        infoRun.setText("Nhân viên: " + first.getTenNhanVien());
        infoRun.addBreak();
        infoRun.setText("Số bàn: " + first.getSoBan());
        infoRun.addBreak();
        infoRun.setText("Ngày thanh toán: " + first.getNgayThanhToan().toString());
        infoRun.addBreak();
        infoRun.addBreak();
        XWPFTable table = document.createTable();
        table.setWidth("100%");
        XWPFTableRow header = table.getRow(0);
        header.getCell(0).setText("STT");
        header.addNewTableCell().setText("Tên món");
        header.addNewTableCell().setText("Số lượng");
        header.addNewTableCell().setText("Giá");
        header.addNewTableCell().setText("Thành tiền");
        int tongTien = 0;
        for (int i = 0; i < danhSach.size(); i++) {
            Invoice item = danhSach.get(i);
            int thanhTien = item.getSoLuong() * item.getGiaTien();
            tongTien += thanhTien;
            XWPFTableRow row = table.createRow();
            row.getCell(0).setText(String.valueOf(i + 1));
            row.getCell(1).setText(item.getTenMon());
            row.getCell(2).setText(String.valueOf(item.getSoLuong()));
            row.getCell(3).setText(item.getGiaTien() + " VNĐ");
            row.getCell(4).setText(thanhTien + " VNĐ");
        }
        XWPFParagraph total = document.createParagraph();
        total.setAlignment(ParagraphAlignment.RIGHT);
        XWPFRun runTotal = total.createRun();
        runTotal.setText("Tổng cộng: " + tongTien + " VNĐ");
        runTotal.setBold(true);
        response.setContentType("application/vnd.openxmlformats-officedocument.wordprocessingml.document");
        response.setHeader("Content-Disposition", "attachment; filename=HoaDon_" + first.getId() + ".docx");
        OutputStream out = response.getOutputStream();
        document.write(out);
        document.close();
        out.close();
    }
}
