<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.Menu" %>
<%
    List<Menu> dsMenu = (List<Menu>) request.getAttribute("dsMenu");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Menu | Hệ thống Cafe</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">

    <style>
        :root {
            --cafe-dark: #4B3832;      
            --cafe-medium: #6F4E37;   
            --cafe-light: #A38B6D;     
            --cafe-cream: #E6D5B8;      
            --cafe-lighter: #F5F0E6;    
            --accent-gold: #C0A080;     
            --text-dark: #3E2723;      
            --text-light: #5D4037;      
            --success-green: #5D8C5A;   
        }

        body {
            background-color: var(--cafe-lighter);
            font-family: 'Roboto', sans-serif;
            color: var(--text-dark);
            line-height: 1.6;
        }

        .card {
            border: none;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(75, 56, 50, 0.1);
            background-color: white;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(75, 56, 50, 0.15);
        }

        .card-header {
            background: linear-gradient(135deg, var(--cafe-dark), var(--cafe-medium));
            color: white;
            font-weight: 600;
            letter-spacing: 0.5px;
            padding: 1rem 1.5rem;
            border-bottom: 2px solid var(--accent-gold);
        }

        .menu-img {
            width: 90px;
            height: 90px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid var(--cafe-cream);
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .menu-img:hover {
            transform: scale(1.05);
            border-color: var(--accent-gold);
            box-shadow: 0 5px 12px rgba(75, 56, 50, 0.2);
        }

        .modal-img {
            max-width: 100%;
            max-height: 80vh;
            border-radius: 8px;
            box-shadow: 0 5px 20px rgba(75, 56, 50, 0.2);
            border: 2px solid var(--cafe-cream);
        }

        .table {
            --bs-table-bg: transparent;
            --bs-table-striped-bg: rgba(230, 213, 184, 0.3);
        }

        .table th {
            background: linear-gradient(135deg, var(--cafe-dark), var(--cafe-medium));
            color: white;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 1px;
            padding: 12px 16px;
            border-bottom: 2px solid var(--accent-gold);
        }

        .table td {
            padding: 14px 16px;
            vertical-align: middle;
            border-color: rgba(230, 213, 184, 0.5);
        }

        .price-tag {
            font-weight: 700;
            color: var(--cafe-dark);
            background-color: rgba(192, 160, 128, 0.15);
            padding: 6px 14px;
            border-radius: 20px;
            border: 1px solid rgba(192, 160, 128, 0.3);
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--cafe-medium), var(--cafe-dark));
            border: none;
            font-weight: 500;
            letter-spacing: 0.5px;
            padding: 8px 20px;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, var(--cafe-dark), var(--cafe-medium));
            transform: translateY(-2px);
        }

        .btn-outline-primary {
            color: var(--cafe-medium);
            border-color: var(--cafe-medium);
            background-color: transparent;
        }

        .btn-outline-primary:hover {
            background: linear-gradient(135deg, var(--cafe-medium), var(--cafe-dark));
            color: white;
            border-color: transparent;
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success-green), #4A7C47);
            border: none;
        }

        .btn-danger {
            background: linear-gradient(135deg, #C45E4D, #A34738);
            border: none;
        }

        .table-hover tbody tr:hover {
            background-color: rgba(230, 213, 184, 0.4);
        }

        h1, h2, h3, h4, h5, h6 {
            font-family: 'Playfair Display', serif;
            color: var(--cafe-dark);
            font-weight: 600;
        }

        .breadcrumb {
            background-color: transparent;
            padding: 0;
        }

        .breadcrumb-item.active {
            color: var(--accent-gold);
            font-weight: 500;
        }

        .form-control {
            border: 1px solid var(--cafe-light);
            padding: 10px 15px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: var(--accent-gold);
            box-shadow: 0 0 0 0.25rem rgba(192, 160, 128, 0.25);
        }

        .modal-header-cafe {
            background: linear-gradient(135deg, var(--cafe-dark), var(--cafe-medium));
            color: white;
            border-bottom: 2px solid var(--accent-gold);
        }

        .cafe-accent {
            color: var(--accent-gold);
        }
    </style>
</head>
<body>
<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-0">
                <i class="bi bi-cup-hot-fill cafe-accent me-2"></i> Quản lý Menu Cafe
            </h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="Admin_dashboard.jsp" class="text-decoration-none"><i class="bi bi-house-door"></i> Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Menu</li>
                </ol>
            </nav>
        </div>
        <a href="Admin_dashboard.jsp" class="btn btn-outline-primary">
            <i class="bi bi-arrow-left"></i> Quay lại
        </a>
    </div>

    <!-- Thêm món mới -->
    <div class="card mb-5">
        <div class="card-header d-flex justify-content-between align-items-center py-3">
            <h5 class="mb-0 fw-bold"><i class="bi bi-plus-circle me-2 cafe-accent"></i>Thêm món mới</h5>
            <button class="btn btn-sm btn-outline-light" type="button" data-bs-toggle="collapse" data-bs-target="#addMenuForm">
                <i class="bi bi-chevron-down"></i>
            </button>
        </div>
        <div class="collapse show" id="addMenuForm">
            <div class="card-body">
                <form method="post" action="MenuServlet" class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Tên món <span class="text-danger">*</span></label>
                        <input type="text" name="tenMon" class="form-control" placeholder="Ví dụ: Cafe đen" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Giá (VNĐ) <span class="text-danger">*</span></label>
                        <input type="number" step="1000" name="gia" class="form-control" placeholder="Ví dụ: 25000" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Tên file hình ảnh <span class="text-danger">*</span></label>
                        <input type="text" name="hinhAnh" class="form-control" placeholder="Ví dụ: images/cafe.jpg" required>
                    </div>
                    <div class="col-md-1 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="bi bi-save me-1"></i> Lưu
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Danh sách món -->
    <div class="card">
        <div class="card-header py-3">
            <h5 class="mb-0 fw-bold"><i class="bi bi-list-ul me-2 cafe-accent"></i>Danh sách món</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th>Mã</th>
                            <th>Tên món</th>
                            <th>Giá</th>
                            <th>Hình ảnh</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (dsMenu != null && !dsMenu.isEmpty()) {
                                for (Menu m : dsMenu) {
                        %>
                        <tr>
                            <td>#<%= m.getMaMon() %></td>
                            <td><%= m.getTenMon() %></td>
                            <td><span class="price-tag"><%= String.format("%,d", (int)m.getGia()) %> VNĐ</span></td>
                            <td>
                                <img src="<%= m.getHinhAnh() %>" alt="Ảnh món" class="menu-img" 
                                     data-bs-toggle="modal" data-bs-target="#imageModal"
                                     onclick="showImageModal('<%= m.getTenMon() %>', '<%= m.getHinhAnh() %>')">
                            </td>
                            <td>
                                <div class="d-flex gap-2">
                                    <a href="MenuServlet?action=delete&maMon=<%= m.getMaMon() %>" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc chắn muốn xóa món này?')">
                                        <i class="bi bi-trash"></i> Xóa
                                    </a>
                                    <a href="MenuServlet?action=edit&maMon=<%= m.getMaMon() %>" class="btn btn-sm btn-success">
                                        <i class="bi bi-pencil"></i> Sửa
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center py-4 text-muted">
                                <i class="bi bi-cup"></i> Menu hiện chưa có món nào.
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Modal hiển thị ảnh lớn -->
<div class="modal fade" id="imageModal" tabindex="-1" aria-labelledby="imageModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header modal-header-cafe">
                <h5 class="modal-title" id="imageModalLabel"></h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <img id="modalImage" src="" alt="Ảnh phóng to" class="modal-img">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Hiển thị ảnh lớn trong modal
    function showImageModal(title, imageSrc) {
        document.getElementById('imageModalLabel').textContent = title;
        document.getElementById('modalImage').src = imageSrc;
    }
    
    // Tự động đóng modal khi click ra ngoài
    document.getElementById('imageModal').addEventListener('click', function(event) {
        if (event.target === this) {
            const modal = bootstrap.Modal.getInstance(this);
            modal.hide();
        }
    });
</script>
</body>
</html>