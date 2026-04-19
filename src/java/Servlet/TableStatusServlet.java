package Servlet;

import DAO.BanDAO;
import Model.Ban;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/TableStatusServlet")
public class TableStatusServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BanDAO dao = new BanDAO();
        List<Ban> dsBan = dao.getAllBan();

        request.setAttribute("dsBan", dsBan);
        RequestDispatcher rd = request.getRequestDispatcher("ban.jsp");
        rd.forward(request, response);
    }
}
