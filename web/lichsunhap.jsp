<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.HoaDonNhap" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    List<HoaDonNhap> dsHoaDon = (List<HoaDonNhap>) request.getAttribute("dsHoaDon");
    Locale locale = new Locale("vi", "VN");
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(locale);
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    double tongTien = 0;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch sử nhập hàng | Quản lý kho hàng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --cafe-dark: #3a2c24;
            --cafe-medium: #5d4037;
            --cafe-light: #8d6e63;
            --cafe-cream: #d7ccc8;
            --cafe-lighter: #efebe9;
            --accent-gold: #d4a762;
        }
        body {
            background-color: var(--cafe-lighter);
        }
        .card {
            border: none;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin-bottom: 1.5rem;
        }
        .card-header {
            background-color: var(--cafe-medium);
            color: white;
            border-radius: 8px 8px 0 0 !important;
        }
        .btn-coffee {
            background-color: var(--cafe-medium);
            color: white;
        }
        .btn-coffee:hover {
            background-color: var(--cafe-dark);
            color: white;
        }
    </style>
</head>
<body>
    <div class="container my-4">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="bi bi-clock-history"></i> Lịch sử nhập hàng</h5>
                <a href="InventoryServlet" class="btn btn-sm btn-coffee">
                    <i class="bi bi-arrow-left"></i> Quay lại
                </a>
            </div>
            <div class="card-body">
                <% if (dsHoaDon != null && !dsHoaDon.isEmpty()) { %>
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Mã hóa đơn</th>
                                    <th>Ngày nhập</th>
                                    <th>Tên hàng</th>
                                    <th>Số lượng</th>
                                    <th>Đơn giá</th>
                                    <th>Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (HoaDonNhap hd : dsHoaDon) {
                                       tongTien += hd.getThanhTien();
                                %>
                                <tr>
                                    <td><%= hd.getMaHoaDon() %></td>
                                    <td><%= dateFormat.format(hd.getNgayNhap()) %></td>
                                    <td><%= hd.getTenHang() %></td>
                                    <td><%= hd.getSoLuongNhap() %> <%= hd.getDonVi() %></td>
                                    <td><%= currencyFormat.format(hd.getDonGiaNhap()) %></td>
                                    <td><%= currencyFormat.format(hd.getThanhTien()) %></td>
                                </tr>
                                <% } %>
                            </tbody>
                            <tfoot>
                                <tr class="table-secondary fw-bold">
                                    <td colspan="5" class="text-end">Tổng cộng:</td>
                                    <td><%= currencyFormat.format(tongTien) %></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                <% } else { %>
                    <div class="text-center py-4">
                        <i class="bi bi-clock-history display-5 text-muted"></i>
                        <h5 class="mt-3">Chưa có lịch sử nhập hàng</h5>
                        <p class="text-muted">Không có giao dịch nhập hàng nào được ghi nhận</p>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
