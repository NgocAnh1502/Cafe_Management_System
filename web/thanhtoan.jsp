<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.HoaDon, Model.Menu, java.util.*" %>
<%
    HoaDon hd = (HoaDon) session.getAttribute("hoaDon");
    List<Menu> monDaChon = (List<Menu>) session.getAttribute("monDaChon");
    Map<Integer, Integer> soLuongMap = (Map<Integer, Integer>) session.getAttribute("soLuongMap");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Thanh toán</title>
        <style>
            body {
                font-family: Arial;
                background: #fafafa;
                padding: 2rem;
            }
            table {
                border-collapse: collapse;
                width: 100%;
                margin-bottom: 2rem;
            }
            th, td {
                border: 1px solid #ccc;
                padding: 0.75rem;
                text-align: left;
            }
            th {
                background-color: #5D4037;
                color: white;
            }
            h2 {
                color: #5D4037;
            }
            .btn {
                padding: 0.75rem 1.5rem;
                background-color: #5D4037;
                color: white;
                border: none;
                cursor: pointer;
                border-radius: 4px;
            }
            .btn:hover {
                background-color: #8D6E63;
            }
        </style>
    </head>
    <body>

        <h2>Thông tin hóa đơn</h2>
        <p><strong>Số bàn:</strong> <%= hd.getSoBan()%></p>
        <p><strong>Khách hàng:</strong> <%= hd.getTenKH()%> <% if (hd.isVip()) { %> (VIP - Giảm 10%) <% }%></p>
        <p><strong>SĐT:</strong> <%= hd.getSdt()%></p>
        <p><strong>Nhân viên:</strong> <%= hd.getTenNV()%></p>

        <table>
            <thead>
                <tr>
                    <th>Tên món</th>
                    <th>Giá</th>
                    <th>Số lượng</th>
                    <th>Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Menu m : monDaChon) {
                        int sl = soLuongMap.get(m.getMaMon());
                        double thanhTien = sl * m.getGia();
                %>
                <tr>
                    <td><%= m.getTenMon()%></td>
                    <td><%= m.getGia()%></td>
                    <td><%= sl%></td>
                    <td><%= thanhTien%></td>
                </tr>
                <% }%>
            </tbody>
        </table>

        <p><strong>Tổng tiền:</strong> <%= hd.getTongTien()%> VNĐ</p>
        <p><strong>Giảm giá:</strong> <%= hd.getGiamGia()%> VNĐ</p>
        <p><strong>Thành tiền phải thanh toán:</strong> <%= hd.getThanhToan()%> VNĐ</p>

        <form action="PaymentServlet" method="post">
            <button type="submit" class="btn">Thanh toán</button>
        </form>

    </body>
</html>
