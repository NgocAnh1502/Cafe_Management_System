<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String tenDangNhap = (String) session.getAttribute("TenDangNhap");
    String quyenTruyCap = (String) session.getAttribute("QuyenTruyCap");

    if (tenDangNhap == null || !"Admin".equals(quyenTruyCap)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String tenNV = (String) session.getAttribute("tenNV");
    if (tenNV == null || tenNV.isEmpty()) {
        tenNV = tenDangNhap;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Hệ Thống Quản Lý Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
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
        .sidebar {
            width: 280px;
            background-color: var(--cafe-dark);
            color: white;
            min-height: 100vh;
            position: fixed;
            transition: all 0.3s;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        .sidebar-header {
            padding: 20px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .sidebar-brand {
            color: white;
            font-weight: 700;
            font-size: 1.2rem;
            text-decoration: none;
        }
        .sidebar-brand i {
            color: var(--accent-gold);
            margin-right: 10px;
        }
        .nav-link {
            color: var(--cafe-cream);
            padding: 12px 20px;
            margin: 5px 0;
            border-radius: 5px;
            transition: all 0.3s;
            font-weight: 500;
        }
        .nav-link:hover, .nav-link.active {
            background-color: rgba(212, 167, 98, 0.2);
            color: white;
        }
        .nav-link i {
            width: 24px;
            text-align: center;
            margin-right: 10px;
            color: var(--accent-gold);
        }
        .main-content {
            margin-left: 280px;
            padding: 30px;
            min-height: 100vh;
        }
        .welcome-card {
            background-color: white;
            border-radius: 10px;
            border-left: 4px solid var(--accent-gold);
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        }
        .welcome-title {
            color: var(--cafe-dark);
            font-weight: 700;
            position: relative;
            padding-bottom: 15px;
        }
        .welcome-title:after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 3px;
            background-color: var(--accent-gold);
        }
        .admin-name {
            color: var(--accent-gold);
            font-weight: 600;
        }
        .feature-card {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            transition: transform 0.3s;
            border-top: 3px solid var(--accent-gold);
        }
        .feature-card:hover {
            transform: translateY(-5px);
        }
        .feature-icon {
            font-size: 2rem;
            color: var(--accent-gold);
            margin-bottom: 15px;
        }
        .btn-logout {
            background-color: transparent;
            border: 1px solid var(--accent-gold);
            color: var(--accent-gold);
            transition: all 0.3s;
        }
        .btn-logout:hover {
            background-color: var(--accent-gold);
            color: white;
        }
    </style>
</head>
<body>
<div class="sidebar">
    <div class="sidebar-header">
        <a href="#" class="sidebar-brand">
            <i class="bi bi-cup-hot"></i> Quản Trị Cafe
        </a>
    </div>
    <div class="px-3 py-4">
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link active" href="#">
                    <i class="bi bi-speedometer2"></i> Bảng điều khiển
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="EmployeeServlet?action=list">
                    <i class="bi bi-people"></i> Quản lý nhân viên
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="MenuServlet?action=list">
                    <i class="bi bi-menu-button"></i> Quản lý menu
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="doanhthu_fake.jsp">
                    <i class="bi bi-graph-up"></i> Thống kê doanh thu
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="InventoryServlet">
                    <i class="bi bi-box-seam"></i> Quản lý kho hàng
                </a>
            </li>
            <li class="nav-item mt-4">
                <form action="<%= request.getContextPath() %>/LogoutServlet" method="post">
                    <button type="submit" class="btn btn-logout w-100">
                        <i class="bi bi-box-arrow-right"></i> Đăng xuất
                    </button>
                </form>
            </li>
        </ul>
    </div>
</div>

<div class="main-content">
    <div class="welcome-card p-4 mb-5">
        <h1 class="welcome-title">Xin chào, <span class="admin-name"><%= tenNV %></span>!</h1>
        <p class="lead mt-3">Chào mừng quản trị viên trở lại hệ thống quản lý Cafe Premium</p>
        <p class="text-muted">Hôm nay là <%= new java.text.SimpleDateFormat("EEEE, dd/MM/yyyy").format(new java.util.Date()) %></p>
    </div>

    <div class="row">
        <div class="col-md-6 mb-4">
            <div class="feature-card p-4 h-100 text-center">
                <i class="bi bi-people feature-icon"></i>
                <h4>Quản lý nhân viên</h4>
                <p class="text-muted">Theo dõi và quản lý thông tin nhân viên, phân quyền truy cập hệ thống</p>
                <a href="EmployeeServlet?action=list" class="btn btn-outline-primary">Truy cập</a>
            </div>
        </div>
        <div class="col-md-6 mb-4">
            <div class="feature-card p-4 h-100 text-center">
                <i class="bi bi-menu-button feature-icon"></i>
                <h4>Quản lý menu</h4>
                <p class="text-muted">Cập nhật danh sách món ăn, đồ uống và giá cả theo mùa</p>
                <a href="MenuServlet?action=list" class="btn btn-outline-primary">Truy cập</a>
            </div>
        </div>
        <div class="col-md-6 mb-4">
            <div class="feature-card p-4 h-100 text-center">
                <i class="bi bi-graph-up feature-icon"></i>
                <h4>Thống kê doanh thu</h4>
                <p class="text-muted">Phân tích doanh thu theo ngày, tuần, tháng và xu hướng bán hàng</p>
                <a href="ThongKeServlet" class="btn btn-outline-primary">Truy cập</a>
            </div>
        </div>
        <div class="col-md-6 mb-4">
            <div class="feature-card p-4 h-100 text-center">
                <i class="bi bi-box-seam feature-icon"></i>
                <h4>Quản lý kho hàng</h4>
                <p class="text-muted">Kiểm soát nguyên vật liệu, cảnh báo hàng tồn kho và đặt hàng</p>
                <a href="InventoryServlet" class="btn btn-outline-primary">Truy cập</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
