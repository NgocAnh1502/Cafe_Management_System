<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm hàng mới | Quản lý kho hàng</title>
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
            max-width: 800px;
            margin: 2rem auto;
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
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0"><i class="bi bi-plus-circle"></i> Thêm hàng mới vào kho</h5>
            </div>
            <div class="card-body">
                <form action="InventoryServlet" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Tên hàng <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="tenHang" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Số lượng <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="soLuong" min="0" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Đơn vị <span class="text-danger">*</span></label>
                            <select class="form-select" name="donVi" required>
                                <option value="kg">kg</option>
                                <option value="gói">Gói</option>
                                <option value="lít">Lít</option>
                                <option value="hộp">Hộp</option>
                                <option value="chai">Chai</option>
                            </select>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Đơn giá <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="donGia" min="0" step="1000" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Ghi chú</label>
                            <input type="text" class="form-control" name="ghiChu">
                        </div>
                    </div>
                    <div class="text-end">
                        <button type="submit" class="btn btn-coffee">
                            <i class="bi bi-save"></i> Lưu lại
                        </button>
                        <a href="InventoryServlet" class="btn btn-outline-secondary ms-2">
                            <i class="bi bi-x-circle"></i> Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>