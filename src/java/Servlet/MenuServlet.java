package Servlet;

import DAO.MenuDAO;
import Model.Menu;
import KN_CSDL.KetNoi;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if (action == null) action = "list";

        try (Connection conn = KetNoi.getConnection()) {
            MenuDAO dao = new MenuDAO(conn);

            switch (action) {
                case "delete":
                    int maMonDelete = Integer.parseInt(request.getParameter("maMon"));
                    dao.deleteMenu(maMonDelete);
                    response.sendRedirect("MenuServlet");
                    break;
                    
                case "edit":
                    int maMonEdit = Integer.parseInt(request.getParameter("maMon"));
                    Menu menu = dao.getMenuById(maMonEdit);
                    request.setAttribute("menu", menu);
                    request.getRequestDispatcher("editMenu.jsp").forward(request, response);
                    break;
                    
                default:
                    List<Menu> list = dao.getAllMenu();
                    request.setAttribute("dsMenu", list);
                    request.getRequestDispatcher("menu.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi xử lý: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        
        try (Connection conn = KetNoi.getConnection()) {
            MenuDAO dao = new MenuDAO(conn);

            if ("update".equals(action)) {
                // Xử lý cập nhật món
                Menu m = new Menu();
                m.setMaMon(Integer.parseInt(request.getParameter("maMon")));
                m.setTenMon(request.getParameter("tenMon"));
                m.setGia(Double.parseDouble(request.getParameter("gia")));
                m.setHinhAnh("images/" + request.getParameter("hinhAnh"));
                
                dao.updateMenu(m);
            } else {
                // Xử lý thêm món mới
                Menu m = new Menu();
                m.setTenMon(request.getParameter("tenMon"));
                m.setGia(Double.parseDouble(request.getParameter("gia")));
                m.setHinhAnh("images/" + request.getParameter("hinhAnh"));
                dao.insertMenu(m);
            }
            
            response.sendRedirect("MenuServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi xử lý: " + e.getMessage());
        }
    }
}