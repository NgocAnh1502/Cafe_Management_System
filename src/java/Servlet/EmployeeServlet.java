package Servlet;

import DAO.NhanVienDAO;
import KN_CSDL.KetNoi;
import Model.NhanVien;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {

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
            NhanVienDAO dao = new NhanVienDAO(conn);

            switch (action) {
                case "delete":
                    int maNV = Integer.parseInt(request.getParameter("maNV"));
                    dao.deleteNhanVien(maNV);
                    response.sendRedirect("EmployeeServlet?action=list");
                    break;

                case "edit":
                    maNV = Integer.parseInt(request.getParameter("maNV"));
                    NhanVien nv = dao.getNhanVienById(maNV);
                    request.setAttribute("nv", nv);
                    RequestDispatcher editForm = request.getRequestDispatcher("form_nhanvien.jsp");
                    editForm.forward(request, response);
                    break;

                case "list":
                default:
                    List<NhanVien> list = dao.getAllNhanVien();
                    request.setAttribute("dsNV", list);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("nhanvien.jsp");
                    dispatcher.forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi xử lý: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try (Connection conn = KetNoi.getConnection()) {
            NhanVienDAO dao = new NhanVienDAO(conn);
            String action = request.getParameter("action");

            NhanVien nv = new NhanVien();
            nv.setTenNV(request.getParameter("tenNV"));
            nv.setSdt(request.getParameter("sdt"));
            nv.setGioiTinh(request.getParameter("gioiTinh"));
            nv.setDiaChi(request.getParameter("diaChi"));
            nv.setViTri(request.getParameter("viTri"));

            double luongCoBan = Double.parseDouble(request.getParameter("luongCoBan"));
            nv.setLuongCoBan(luongCoBan);

            if ("update".equals(action)) {
                nv.setMaNV(Integer.parseInt(request.getParameter("maNV")));
                dao.updateNhanVien(nv);
                response.sendRedirect("EmployeeServlet?action=list");
            } else {
                String tenDangNhap = request.getParameter("tenDangNhap");
                String matKhau = request.getParameter("matKhau");
                String quyenTruyCap = request.getParameter("quyenTruyCap");

                dao.insertNhanVien(nv, tenDangNhap, matKhau, quyenTruyCap);
                response.sendRedirect("EmployeeServlet?action=list");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi xử lý POST: " + e.getMessage());
        }
    }
}
