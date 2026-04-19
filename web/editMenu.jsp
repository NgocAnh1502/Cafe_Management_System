<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Menu" %>
<%
    Menu menu = (Menu) request.getAttribute("menu");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa món | Hệ thống Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --cafe-dark: #4B3832;
            --cafe-medium: #6F4E37;
            --cafe-light: #A38B6D;
            --cafe-cream: #E6D5B8;
            --cafe-lighter: #F5F0E6;
            --accent-gold: #C0A080;
        }
        
        body {
            background-color: var(--cafe-lighter);
        }
        
        .card {
            border: none;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(75, 56, 50, 0.1);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--cafe-medium), var(--cafe-dark));
            border: none;
        }
    </style>
</head>
<body>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header py-3" style="background: linear-gradient(135deg, var(--cafe-dark), var(--cafe-medium)); color: white;">
                    <h5 class="mb-0 fw-bold"><i class="bi bi-pencil-square me-2"></i>Chỉnh sửa món</h5>
                </div>
                <div class="card-body">
                    <form method="post" action="MenuServlet">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="maMon" value="<%= menu.getMaMon() %>">
                        
                        <div class="mb-3">
                            <label class="form-label">Tên món <span class="text-danger">*</span></label>
                            <input type="text" name="tenMon" class="form-control" value="<%= menu.getTenMon() %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Giá (VNĐ) <span class="text-danger">*</span></label>
                            <input type="number" name="gia" class="form-control" value="<%= (int)menu.getGia() %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Hình ảnh <span class="text-danger">*</span></label>
                            <input type="text" name="hinhAnh" class="form-control" value="<%= menu.getHinhAnh() %>" required>
                            <small class="text-muted">Đường dẫn ảnh (ví dụ: images/cafe.jpg)</small>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="MenuServlet" class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-left"></i> Quay lại
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-save"></i> Lưu thay đổi
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>