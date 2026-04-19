<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="Model.NhanVien" %>
<%
    NhanVien nv = (NhanVien) request.getAttribute("nv");
    boolean isEdit = (nv != null);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isEdit ? "Cập nhật" : "Thêm mới" %> nhân viên | Hệ thống Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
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
            font-family: 'Playfair Display', serif;
            background-color: var(--cafe-lighter);
            color: var(--cafe-dark);
        }

        .form-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            max-width: 600px;
            margin: 50px auto;
            border-top: 4px solid var(--accent-gold);
        }

        .form-title {
            color: var(--cafe-dark);
            font-weight: 700;
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            padding-bottom: 15px;
        }

        .form-title:after {
            content: '';
            position: absolute;
            left: 50%;
            bottom: 0;
            width: 80px;
            height: 3px;
            background-color: var(--accent-gold);
            transform: translateX(-50%);
        }

        .form-label {
            font-weight: 600;
            color: var(--cafe-medium);
            margin-bottom: 8px;
        }

        .form-control, .form-select {
            border-radius: 5px;
            padding: 12px 15px;
            border: 1px solid var(--cafe-cream);
            margin-bottom: 20px;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--accent-gold);
            box-shadow: 0 0 0 0.25rem rgba(212, 167, 98, 0.25);
        }

        .btn-submit {
            background-color: var(--cafe-medium);
            border: none;
            color: white;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            border-radius: 5px;
            transition: all 0.3s;
        }

        .btn-submit:hover {
            background-color: var(--cafe-dark);
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: var(--cafe-medium);
            text-decoration: none;
            font-weight: 500;
        }

        .back-link:hover {
            color: var(--cafe-dark);
            text-decoration: underline;
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="container">
        <div class="form-container">
            <h2 class="form-title">
                <i class="bi bi-person-<%= isEdit ? "check" : "plus" %>"></i> 
                <%= isEdit ? "CẬP NHẬT" : "THÊM MỚI" %> NHÂN VIÊN
            </h2>

            <form method="post" action="EmployeeServlet" accept-charset="UTF-8">
                <% if (isEdit) { %>
                    <input type="hidden" name="action" value="update" />
                    <input type="hidden" name="maNV" value="<%= nv.getMaNV() %>" />
                <% } else { %>
                    <input type="hidden" name="action" value="create" />
                <% } %>

                <div class="row">
                    <div class="col-md-6">
                        <label class="form-label">Họ và tên</label>
                        <input type="text" class="form-control" name="tenNV" 
                               value="<%= isEdit ? nv.getTenNV() : "" %>" required 
                               placeholder="Nhập họ và tên nhân viên">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Số điện thoại</label>
                        <input type="text" class="form-control" name="sdt" 
                               value="<%= isEdit ? nv.getSdt() : "" %>" required 
                               placeholder="Nhập số điện thoại">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <label class="form-label">Giới tính</label>
                        <select class="form-select" name="gioiTinh">
                            <option value="Nam" <%= isEdit && "Nam".equals(nv.getGioiTinh()) ? "selected" : "" %>>Nam</option>
                            <option value="Nữ" <%= isEdit && "Nữ".equals(nv.getGioiTinh()) ? "selected" : "" %>>Nữ</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Vị trí</label>
                        <input type="text" class="form-control" name="viTri" 
                               value="<%= isEdit ? nv.getViTri() : "" %>" 
                               placeholder="Nhập vị trí công việc">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Địa chỉ</label>
                    <input type="text" class="form-control" name="diaChi" 
                           value="<%= isEdit ? nv.getDiaChi() : "" %>" 
                           placeholder="Nhập địa chỉ">
                </div>

                <!-- ✅ THÊM LƯƠNG CƠ BẢN -->
                <div class="mb-3">
                    <label class="form-label">Lương cơ bản</label>
                    <input type="number" step="0.01" class="form-control" name="luongCoBan"
                           value="<%= isEdit ? nv.getLuongCoBan() : "" %>" required
                           placeholder="Nhập lương cơ bản">
                </div>

                <% if (!isEdit) { %>
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label">Tên đăng nhập</label>
                            <input type="text" class="form-control" name="tenDangNhap" required 
                                   placeholder="Nhập tên đăng nhập">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Mật khẩu</label>
                            <input type="password" class="form-control" name="matKhau" required 
                                   placeholder="Nhập mật khẩu">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Quyền truy cập</label>
                        <select class="form-select" name="quyenTruyCap">
                            <option value="Admin">Quản trị viên</option>
                            <option value="NhanVien" selected>Nhân viên</option>
                        </select>
                    </div>
                <% } %>

                <button type="submit" class="btn btn-submit">
                    <i class="bi bi-save"></i> <%= isEdit ? "CẬP NHẬT" : "THÊM MỚI" %>
                </button>

                <a href="EmployeeServlet?action=list" class="back-link">
                    <i class="bi bi-arrow-left"></i> Quay lại danh sách
                </a>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
