<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.KhoHang" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.util.Objects" %>
<%
    String message = (String) session.getAttribute("message");
    if (message != null) {
%>
    <div class="alert alert-info alert-dismissible fade show" role="alert">
        <%= message %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<%
        session.removeAttribute("message");
    }
%>
<%
    List<KhoHang> dsKho = (List<KhoHang>) request.getAttribute("dsKho");
    boolean showImportForm = request.getAttribute("showImportForm") != null;
    Locale locale = new Locale("vi", "VN");
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(locale);
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý kho hàng | Hệ thống quán cafe</title>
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
            font-family: 'Nunito', sans-serif;
        }

        .header {
            background-color: var(--cafe-dark);
            color: white;
            padding: 1rem 0;
            border-bottom: 3px solid var(--accent-gold);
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

        .status-need {
            background-color: #dc3545;
            color: white;
        }

        .status-low {
            background-color: #ffc107;
            color: var(--cafe-dark);
        }

        .status-ok {
            background-color: #28a745;
            color: white;
        }

        .btn-coffee {
            background-color: var(--cafe-medium);
            color: white;
        }

        .btn-coffee:hover {
            background-color: var(--cafe-dark);
            color: white;
        }

        .import-form {
            background-color: #fff8e1;
            border-left: 4px solid var(--accent-gold);
        }

        .item-icon {
            width: 36px;
            height: 36px;
            background-color: var(--cafe-cream);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--cafe-medium);
        }
    </style>
</head>
<body>
    <div class="header mb-4">
        <div class="container">
            <h1><i class="bi bi-box-seam"></i> Quản lý kho hàng</h1>
            <div class="mt-2">
                <a href="Admin_dashboard.jsp" class="btn btn-outline-light btn-sm">
                    <i class="bi bi-arrow-left-circle"></i> Quay lại trang quản trị
                </a>
            </div>
        </div>
    </div>

    <div class="container">
        <% if (showImportForm) { %>
        <div class="card import-form mb-4">
            <div class="card-header">
                <h5 class="mb-0"><i class="bi bi-truck"></i> Nhập hàng</h5>
            </div>
            <div class="card-body">
                <form action="InventoryServlet" method="post">
                    <input type="hidden" name="action" value="import">
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Mã hàng</th>
                                    <th>Tên hàng</th>
                                    <th>Số lượng nhập</th>
                                    <th>Đơn giá nhập</th>
                                    <th>Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (KhoHang item : dsKho) { %>
                                <tr>
                                    <td>
                                        <%= item.getMaHang() %>
                                        <input type="hidden" name="maHang" value="<%= item.getMaHang() %>">
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="item-icon me-2">
                                                <i class="bi bi-box"></i>
                                            </div>
                                            <div>
                                                <strong><%= item.getTenHang() %></strong>
                                                <div class="text-muted small"><%= item.getDonVi() %></div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <input type="number" name="soLuong" class="form-control" 
                                               value="<%= item.getSoLuong() < 10 ? 50 : 20 %>" min="1" required>
                                    </td>
                                    <td>
                                        <input type="number" name="donGia" class="form-control" 
                                               value="<%= item.getDonGia() > 0 ? item.getDonGia() : 100000 %>" 
                                               min="0" step="1000" required>
                                    </td>
                                    <td class="text-end">0₫</td>
                                </tr>
                                <% } %>
                                <tr class="table-active">
                                    <td colspan="4" class="text-end fw-bold">Tổng cộng:</td>
                                    <td class="text-end fw-bold">0₫</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="text-end mt-3">
                        <button type="submit" class="btn btn-coffee">
                            <i class="bi bi-check-circle"></i> Xác nhận nhập hàng
                        </button>
                        <a href="InventoryServlet" class="btn btn-outline-secondary ms-2">
                            <i class="bi bi-x-circle"></i> Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>
        </div>
        <% } %>

        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="bi bi-boxes"></i> Danh sách hàng trong kho</h5>
                <div class="d-flex gap-2">
                    <a href="InventoryServlet?action=needImport" class="btn btn-sm btn-outline-warning">
                        <i class="bi bi-exclamation-triangle"></i> Hàng cần nhập
                    </a>

                    <!-- ✅ Nút dẫn đúng đến lịch sử nhập hàng -->
                    <a href="InventoryServlet?action=importHistory" class="btn btn-sm btn-outline-info">
                        <i class="bi bi-receipt"></i> Xem hóa đơn nhập
                    </a>

                    <a href="add_khohang.jsp" class="btn btn-sm btn-coffee">
                        <i class="bi bi-plus-lg"></i> Thêm mới
                    </a>
                </div>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Mã</th>
                                <th>Tên hàng</th>
                                <th>Số lượng</th>
                                <th>Đơn vị</th>
                                <th>Đơn giá</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (dsKho != null && !dsKho.isEmpty()) { %>
                                <% for (KhoHang item : dsKho) {
                                    String statusClass = "";
                                    if ("Cần nhập".equals(item.getTrangThai())) {
                                        statusClass = "status-need";
                                    } else if ("Sắp hết".equals(item.getTrangThai())) {
                                        statusClass = "status-low";
                                    } else {
                                        statusClass = "status-ok";
                                    }
                                %>
                                <tr>
                                    <td><%= item.getMaHang() %></td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="item-icon me-2">
                                                <i class="bi bi-box"></i>
                                            </div>
                                            <div>
                                                <strong><%= item.getTenHang() %></strong>
                                                <% if (item.getGhiChu() != null && !item.getGhiChu().isEmpty()) { %>
                                                    <div class="text-muted small"><%= item.getGhiChu() %></div>
                                                <% } %>
                                            </div>
                                        </div>
                                    </td>
                                    <td><%= item.getSoLuong() %></td>
                                    <td><%= item.getDonVi() %></td>
                                    <td><%= currencyFormat.format(item.getDonGia()) %></td>
                                    <td>
                                        <span class="badge <%= statusClass %> rounded-pill"><%= item.getTrangThai() %></span>
                                    </td>
                                    <td>
                                        <a href="InventoryServlet?action=edit&maHang=<%= item.getMaHang() %>" class="btn btn-sm btn-outline-primary me-1">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="InventoryServlet?action=delete&maHang=<%= item.getMaHang() %>" class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa hàng này?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                                <% } %>
                            <% } else { %>
                                <tr>
                                    <td colspan="7" class="text-center py-4">
                                        <i class="bi bi-box-seam display-5 text-muted"></i>
                                        <h5 class="mt-3">Kho hàng trống</h5>
                                        <p class="text-muted">Chưa có hàng hóa nào trong kho</p>
                                        <a href="add_khohang.jsp" class="btn btn-coffee">
                                            <i class="bi bi-plus-lg"></i> Thêm hàng mới
                                        </a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <% if (showImportForm) { %>
    <script>
        document.querySelectorAll('input[name="soLuong"], input[name="donGia"]').forEach(input => {
            input.addEventListener('input', calculateTotals);
        });

        function calculateTotals() {
            let total = 0;
            const rows = document.querySelectorAll('.import-form tbody tr');

            rows.forEach(row => {
                if (row.classList.contains('table-active')) return;

                const quantity = parseFloat(row.querySelector('input[name="soLuong"]').value) || 0;
                const price = parseFloat(row.querySelector('input[name="donGia"]').value) || 0;
                const subtotal = quantity * price;

                row.querySelector('td:last-child').textContent = subtotal.toLocaleString('vi-VN', {
                    style: 'currency',
                    currency: 'VND'
                });

                total += subtotal;
            });

            document.querySelector('.import-form .table-active td:last-child').textContent =
                total.toLocaleString('vi-VN', { style: 'currency', currency: 'VND' });
        }

        calculateTotals();
    </script>
    <% } %>
</body>
</html>
