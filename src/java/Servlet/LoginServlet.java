package Servlet;

import KN_CSDL.KetNoi;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String Username = request.getParameter("username");
        String Password = request.getParameter("password");
        String Role = request.getParameter("role");

        System.out.println("DEBUG: LoginServlet được gọi");
        System.out.println("DEBUG: Username = " + Username);
        System.out.println("DEBUG: Password = " + Password);
        System.out.println("DEBUG: Role = " + Role);

        if (Username == null || Username.trim().isEmpty()
                || Password == null || Password.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection conn = KetNoi.getConnection()) {
            String sql = "SELECT t.TenDangNhap, t.MatKhau, t.QuyenTruyCap, nv.tenNV " +
                         "FROM taikhoan t JOIN nhanvien nv ON t.maNV = nv.maNV " +
                         "WHERE t.TenDangNhap = ? AND t.MatKhau = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, Username);
            stmt.setString(2, Password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String userRole = rs.getString("QuyenTruyCap");

                if (userRole.equals(Role)) {
                    // Đăng nhập thành công
                    HttpSession session = request.getSession();
                    session.setAttribute("TenDangNhap", rs.getString("TenDangNhap"));
                    session.setAttribute("QuyenTruyCap", userRole);
                    session.setAttribute("tenNV", rs.getString("tenNV"));

                    System.out.println("DEBUG: Đăng nhập thành công - Tên nhân viên: " + rs.getString("tenNV"));

                    // Điều hướng theo vai trò
                    if ("Admin".equals(Role)) {
                        response.sendRedirect(request.getContextPath() + "/Admin_dashboard.jsp");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/NV_dashboard.jsp");
                    }

                } else {
                    System.out.println("DEBUG: Sai quyền truy cập. Người dùng là: " + userRole);
                    HttpSession session = request.getSession();
                    session.setAttribute("error", "Sai quyền truy cập. Vui lòng chọn đúng vai trò.");
                    response.sendRedirect(request.getContextPath() + "/login.jsp");
                }

            } else {
                System.out.println("DEBUG: Sai tên đăng nhập hoặc mật khẩu.");
                HttpSession session = request.getSession();
                session.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu.");
                response.sendRedirect(request.getContextPath() + "/login.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}
