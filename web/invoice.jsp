<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<html>
    <head>
        <meta charset="UTF-8">
        <title>Hóa đơn | Coffee House</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f9f6f2;
                font-family: 'Segoe UI', sans-serif;
            }

            .invoice-card {
                border-radius: 15px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                background-color: #fff;
                overflow: hidden;
                border: 1px solid #e0dcd7;
            }


            .invoice-title {
                background-color: #6F4E37;
                color: #fff;
                padding: 16px 24px;
                font-size: 20px;
                font-weight: bold;
                border-bottom: 1px solid #d1c7be;
            }


            .info-bar {
                background-color: #f4ece7;
                padding: 10px 25px;
                font-size: 14px;
                color: #333;
                border-bottom: 1px solid #ddd;
            }

            .table th {
                background-color: #f8f5f2;
                font-weight: 600;
                text-align: center;
            }

            .table td {
                vertical-align: middle;
                text-align: center;
            }

            .btn-pay {
                background-color: #6F4E37;
                color: white;
                padding: 8px 20px;
                font-weight: bold;
                border: none;
                border-radius: 8px;
                transition: 0.3s ease;
            }

            .btn-pay:hover {
                background-color: #4B3621;
            }

            .total-bar {
                font-weight: bold;
                text-align: right;
                margin-right: 10px;
                font-size: 16px;
            }
        </style>
    </head>
    <body>
        <div class="container my-5">
            <a href="NV_dashboard.jsp" class="btn btn-secondary me-2">
                <i class="bi bi-arrow-left-circle"></i> Quay lại
            </a>

            <h2 class="text-center mb-4">Danh sách hóa đơn</h2>

            <%
                Map<Integer, List<String[]>> hoaDonTheoBan
                        = (Map<Integer, List<String[]>>) request.getAttribute("hoaDonTheoBan");
                if (hoaDonTheoBan != null) {
                    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));

                    for (Map.Entry<Integer, List<String[]>> entry : hoaDonTheoBan.entrySet()) {
                        int soBan = entry.getKey();
                        List<String[]> dsMon = entry.getValue();
                        int tongTien = 0;
            %>
            <div class="card mb-4 invoice-card">
                <div class="invoice-title">
                    Bàn số <%= soBan%>
                </div>
                <div class="info-bar">
                    <%
                        String tenNV = dsMon.get(0)[3];
                        String tenKH = dsMon.get(0)[4];
                    %>
                    <strong>Nhân viên:</strong> <%= tenNV%> &nbsp;&nbsp;|&nbsp;&nbsp;
                    <strong>Khách:</strong> <%= tenKH%>
                </div>
                <div class="card-body p-4">
                    <table class="table table-bordered table-hover">
                        <thead>
                            <tr>
                                <th>Tên món</th>
                                <th>Số lượng</th>
                                <th>Thành tiền (VNĐ)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (String[] mon : dsMon) {
                                    String tenMon = mon[0];
                                    int soLuong = Integer.parseInt(mon[1]);
                                    int thanhTien = Integer.parseInt(mon[2]);
                                    tongTien += thanhTien;
                            %>
                            <tr>
                                <td><%= tenMon%></td>
                                <td><%= soLuong%></td>
                                <td><%= nf.format(thanhTien)%></td>
                            </tr>
                            <% }%>
                        </tbody>
                    </table>

                    <div class="d-flex justify-content-between align-items-center mt-4">
                        <div class="total-bar">Tổng tiền: <%= nf.format(tongTien)%> VNĐ</div>
                        <form action="PaymentServlet" method="get">
                            <input type="hidden" name="soBan" value="<%= soBan%>">
                            <button class="btn btn-pay" type="submit">Thanh toán</button>
                        </form>
                    </div>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <div class="alert alert-info text-center">Không có hóa đơn nào hiện tại.</div>
            <%
                }
            %>
        </div>
    </body>
</html>