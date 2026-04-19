<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>

<%
    int soBan = (int) request.getAttribute("soBan");
    List<String[]> hoaDon = (List<String[]>) request.getAttribute("hoaDon");
    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
    int tongTien = 0;
%>


<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Thanh toán - Bàn số <%= soBan%></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
        <style>
            body {
                background-color: #f9f5f0;
                color: #4b3621;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            .container {
                background-color: #fff;
                border-radius: 10px;
                padding: 30px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                margin-top: 60px;
            }

            h2 {
                color: #5D4037;
                margin-bottom: 25px;
            }

            table th {
                background-color: #E6D5C3;
                color: #4B3621;
            }

            .btn-coffee {
                background-color: #6F4E37;
                border: none;
                color: white;
            }

            .btn-coffee:hover {
                background-color: #4B3621;
            }

            .btn-secondary {
                background-color: #B0BEC5;
                border: none;
                color: white;
            }

            .btn-secondary:hover {
                background-color: #90A4AE;
            }

            .text-end strong {
                font-size: 1.2rem;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Thanh toán - Bàn số <%= soBan%></h2>

            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Tên món</th>
                        <th>Số lượng</th>
                        <th>Thành tiền (VNĐ)</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (String[] item : hoaDon) {
                            String tenMon = item[0];
                            int soLuong = Integer.parseInt(item[1]);
                            int tien = Integer.parseInt(item[2]);
                            tongTien += tien;
                    %>
                    <tr>
                        <td><%= tenMon%></td>
                        <td><%= soLuong%></td>
                        <td><%= nf.format(tien)%></td>
                    </tr>
                    <% }%>
                </tbody>
            </table>

            <div class="text-end mb-4">
                <strong>Tổng cộng: <%= nf.format(tongTien)%> VNĐ</strong>
            </div>

            <c:if test="${not empty successMessage}">
                <div class="alert alert-success text-center fw-bold" role="alert">
                    ${successMessage}
                </div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger text-center fw-bold" role="alert">
                    ${errorMessage}
                </div>
            </c:if>
            <form action="PaymentServlet" method="post" class="text-end">
                <input type="hidden" name="soBan" value="<%= soBan%>">
                <div class="mb-3 text-start">
                    <label for="maHoaDon" class="form-label">Nhập mã hóa đơn:</label>
                    <input type="number" class="form-control" name="maHoaDon" id="maHoaDon" required placeholder="VD: 123" value="${maHoaDon}">
                </div>

                <button type="button" class="btn btn-outline-dark me-2" data-bs-toggle="modal" data-bs-target="#qrModal">
                    <i class="bi bi-credit-card-2-front"></i> Phương thức thanh toán
                </button>

                <button type="submit" class="btn btn-coffee me-2" name="action" value="thanhToan">
                    <i class="bi bi-check-circle"></i> Xác nhận đã thanh toán
                </button>

                <button type="button" class="btn btn-outline-primary me-2" onclick="inHoaDon()">
                    <i class="bi bi-printer"></i> In hóa đơn
                </button>

                <button type="submit" class="btn btn-danger me-2" name="action" value="xoaHoaDon" onclick="return confirm('Xác nhận xóa hóa đơn bàn này?')">
                    🗑 Xóa hóa đơn
                </button>

                <a href="InvoiceServlet" class="btn btn-secondary">
                    <i class="bi bi-arrow-left-circle"></i> Quay lại
                </a>
            </form>

            <!--hiện mã QR -->
            <div class="modal fade" id="qrModal" tabindex="-1" aria-labelledby="qrModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="qrModalLabel">Quét mã để thanh toán</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                        </div>
                        <div class="modal-body text-center">
                            <img src="images/qr_momo.png" alt="QR Code" style="width: 250px; height: auto;">
                            <p class="mt-3">Vui lòng sử dụng Momo hoặc ngân hàng để quét mã và thanh toán</p>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                    function inHoaDon() {
                        const maHD = document.getElementById("maHoaDon").value.trim();
                        if (!maHD || isNaN(maHD)) {
                            alert("Vui lòng nhập mã hóa đơn hợp lệ!");
                            return;
                        }
                        console.log("Mã hóa đơn:", maHD); // Kiểm tra log
                        window.open("ExportInvoiceServlet?maHoaDon=" + encodeURIComponent(maHD), "_blank");
                    }
        </script>
    </body>
</html>