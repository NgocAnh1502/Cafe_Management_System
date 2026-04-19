<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="Model.Invoice" %>

<html>
    <head>
        <title>Lịch sử hóa đơn</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                background-color: #fdfaf6;
                padding: 20px;
            }

            h2 {
                text-align: center;
                margin-bottom: 30px;
                color: #333;
            }

            .invoice-card {
                background-color: #fff;
                border-radius: 15px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                margin-bottom: 30px;
                overflow: hidden;
            }

            .invoice-header {
                background-color: #6d4c41;
                color: white;
                padding: 15px 20px;
                font-size: 20px;
                font-weight: bold;
            }

            .invoice-info {
                padding: 10px 20px;
                background-color: #f7f1ed;
                font-size: 16px;
            }

            .invoice-table {
                width: 100%;
                border-collapse: collapse;
                margin: 0;
            }

            .invoice-table th, .invoice-table td {
                padding: 10px;
                border: 1px solid #e0dcd8;
                text-align: center;
            }

            .invoice-table th {
                background-color: #f0eae6;
            }

            .total {
                text-align: right;
                padding: 15px 20px;
                font-weight: bold;
                font-size: 16px;
            }

            .back-button {
                display: inline-block;
                background-color: #6c757d;
                color: white;
                padding: 10px 20px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: 500;
                transition: background-color 0.3s ease;
            }

            .back-button:hover {
                background-color: #5a6268;
            }

        </style>
    </head>
    <body>
        <a href="NV_dashboard.jsp" class="back-button">Quay lại</a>

        <h2>Lịch sử hóa đơn</h2>

        <%
            List<Invoice> invoiceList = (List<Invoice>) request.getAttribute("invoiceList");

            Map<String, List<Invoice>> groupedInvoices = new LinkedHashMap<>();

            if (invoiceList != null) {
                for (Invoice inv : invoiceList) {
                    String key = "Bàn " + inv.getSoBan() + " - " + inv.getNgayThanhToan();
                    groupedInvoices.computeIfAbsent(key, k -> new ArrayList<>()).add(inv);
                }
            }
        %>

        <% for (Map.Entry<String, List<Invoice>> entry : groupedInvoices.entrySet()) {
                List<Invoice> invoices = entry.getValue();
                Invoice first = invoices.get(0);
                int tongTien = 0;
        %>

        <div class="invoice-card">
            <div class="invoice-header">Bàn số <%= first.getSoBan()%></div>
            <div class="invoice-info">
                Nhân viên: <strong><%= first.getTenNhanVien()%></strong> &nbsp;|&nbsp;
                Khách: <strong><%= first.getTenKhachHang()%></strong> &nbsp;|&nbsp;
                Ngày thanh toán: <strong><%= first.getNgayThanhToan()%></strong>
            </div>
            <table class="invoice-table">
                <tr>
                    <th>Tên món</th>
                    <th>Số lượng</th>
                    <th>Giá (VNĐ)</th>
                    <th>Thành tiền (VNĐ)</th>
                </tr>
                <% for (Invoice inv : invoices) {
                        int thanhTien = inv.getSoLuong() * inv.getGiaTien();
                        tongTien += thanhTien;
                %>
                <tr>
                    <td><%= inv.getTenMon()%></td>
                    <td><%= inv.getSoLuong()%></td>
                    <td><%= String.format("%,d", inv.getGiaTien())%></td>
                    <td><%= String.format("%,d", thanhTien)%></td>
                </tr>
                <% }%>
            </table>
            <div class="total">
                Tổng tiền: <%= String.format("%,d", tongTien)%> VNĐ
            </div>
        </div>

        <% }%>
    </body>
</html>