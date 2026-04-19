<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String tenDangNhap = (String) session.getAttribute("TenDangNhap");
    String quyenTruyCap = (String) session.getAttribute("QuyenTruyCap");
    String tenNhanVien = (String) session.getAttribute("tenNV");

    if (tenDangNhap == null || !"NhanVien".equals(quyenTruyCap)) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (tenNhanVien == null) {
        tenNhanVien = "Không xác định";
    }
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Nhân Viên - Hệ Thống Quản Lý Quán Cafe</title>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary-color: #5D4037;
                --primary-light: #8D6E63;
                --secondary-color: #A1887F;
                --accent-color: #5D4037;
                --light-color: #FAFAFA;
                --dark-color: #263238;
                --gray-light: #ECEFF1;
                --gray-medium: #B0BEC5;
                --text-dark: #212121;
                --text-light: #757575;
                --white: #FFFFFF;

                --success-color: #8D6E63;
                --danger-color: #D32F2F;
                --warning-color: #FFA000;
                --info-color: #5D4037;

                --shadow-sm: 0 1px 3px rgba(0,0,0,0.12);
                --shadow-md: 0 4px 6px rgba(0,0,0,0.1);
                --shadow-lg: 0 10px 20px rgba(0,0,0,0.1);
                --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            }

            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                font-family: 'Montserrat', sans-serif;
                display: flex;
                min-height: 100vh;
                background-color: var(--light-color);
                color: var(--text-dark);
                line-height: 1.6;
            }

            .sidebar {
                width: 280px;
                background: linear-gradient(135deg, var(--primary-color), var(--dark-color));
                color: var(--white);
                padding: 2rem 1.5rem;
                box-shadow: var(--shadow-md);
                position: relative;
                z-index: 10;
                display: flex;
                flex-direction: column;
            }

            .sidebar-header {
                display: flex;
                align-items: center;
                margin-bottom: 2rem;
                padding-bottom: 1rem;
                border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            }

            .sidebar-header i {
                font-size: 1.75rem;
                margin-right: 0.75rem;
                color: var(--gray-light);
            }

            .sidebar-header h2 {
                font-size: 1.25rem;
                font-weight: 600;
            }

            .nav-menu {
                margin-top: auto;
                margin-bottom: auto;
            }

            .nav-item {
                display: flex;
                align-items: center;
                padding: 0.75rem 1rem;
                margin: 0.5rem 0;
                background-color: rgba(255, 255, 255, 0.1);
                color: var(--white);
                text-decoration: none;
                border-radius: 6px;
                transition: var(--transition);
                font-weight: 500;
            }

            .nav-item i {
                width: 1.5rem;
                text-align: center;
                margin-right: 0.75rem;
                font-size: 1rem;
            }

            .nav-item:hover {
                background-color: rgba(255, 255, 255, 0.2);
                transform: translateX(5px);
            }

            .nav-item.active {
                background-color: var(--primary-light);
                color: var(--white);
                font-weight: 600;
                box-shadow: var(--shadow-sm);
            }

            .content {
                flex-grow: 1;
                padding: 2rem;
                background-color: var(--white);
                overflow-y: auto;
            }

            .welcome-section {
                background: var(--white);
                padding: 1.75rem;
                border-radius: 0.75rem;
                box-shadow: var(--shadow-sm);
                margin-bottom: 2rem;
                border-left: 5px solid var(--primary-color);
            }

            .welcome-section h1 {
                color: var(--primary-color);
                margin-bottom: 0.75rem;
                font-size: 1.75rem;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }

            .welcome-section p {
                color: var(--text-light);
                max-width: 800px;
            }

            /* Bảng chức năng chính */
            .feature-board {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 1.5rem;
                margin-top: 2rem;
            }

            .feature-card {
                background: var(--white);
                padding: 1.75rem;
                border-radius: 0.75rem;
                box-shadow: var(--shadow-md);
                transition: var(--transition);
                cursor: pointer;
                border-top: 4px solid var(--primary-color);
                display: flex;
                flex-direction: column;
                height: 100%;
                position: relative;
                overflow: hidden;
            }

            .feature-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-lg);
            }

            .feature-card i {
                font-size: 2.5rem;
                color: var(--primary-color);
                margin-bottom: 1.25rem;
                transition: var(--transition);
            }

            .feature-card:hover i {
                transform: scale(1.1);
            }

            .feature-card h3 {
                font-size: 1.25rem;
                margin-bottom: 0.75rem;
                color: var(--text-dark);
                font-weight: 600;
            }

            .feature-card p {
                font-size: 0.9rem;
                color: var(--text-light);
                margin-bottom: 1rem;
                flex-grow: 1;
            }

            .feature-card .btn {
                align-self: flex-start;
                padding: 0.5rem 1.25rem;
                background-color: var(--primary-color);
                color: var(--white);
                border: none;
                border-radius: 4px;
                font-weight: 500;
                cursor: pointer;
                transition: var(--transition);
                margin-top: auto;
            }

            .feature-card .btn:hover {
                background-color: var(--primary-light);
            }

            .logout-btn {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 100%;
                padding: 0.75rem;
                margin-top: 2rem;
                background-color: var(--danger-color);
                color: var(--white);
                border: none;
                border-radius: 6px;
                font-weight: 500;
                cursor: pointer;
                transition: var(--transition);
            }

            .logout-btn i {
                margin-right: 0.5rem;
            }

            .logout-btn:hover {
                background-color: #C62828;
            }

            .user-profile {
                display: flex;
                align-items: center;
                margin-bottom: 1.75rem;
                padding: 1rem;
                background-color: rgba(255, 255, 255, 0.1);
                border-radius: 0.5rem;
            }

            .user-profile i {
                font-size: 1.25rem;
                margin-right: 0.75rem;
                color: var(--gray-light);
            }

            .user-info h3 {
                font-size: 1rem;
                margin-bottom: 0.25rem;
                font-weight: 500;
            }

            .user-info p {
                font-size: 0.75rem;
                opacity: 0.8;
                display: flex;
                align-items: center;
            }

            .badge {
                display: inline-block;
                padding: 0.2rem 0.5rem;
                background-color: var(--primary-light);
                color: var(--white);
                border-radius: 10px;
                font-size: 0.7rem;
                font-weight: 600;
                margin-left: 0.5rem;
            }

            /* Responsive */
            @media (max-width: 992px) {
                body {
                    flex-direction: column;
                }

                .sidebar {
                    width: 100%;
                    padding: 1.5rem;
                }

                .content {
                    padding: 1.5rem;
                }
            }

            @media (max-width: 768px) {
                .feature-board {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>

        <div class="sidebar">
            <div class="sidebar-header">
                <i class="fas fa-coffee"></i>
                <h2>Nhân viên phục vụ</h2>
            </div>

            <div class="user-profile">
                <i class="fas fa-user-tie"></i>
                <div class="user-info">
                    <h3><%= tenNhanVien%></h3>
                    <p>Nhân viên <span class="badge">Đang hoạt động</span></p>
                </div>
            </div>

            <div class="nav-menu">
                <a href="TableStatusServlet" class="nav-item active">
                    <i class="fas fa-chair"></i>
                    Quản lý bàn
                </a>
                <a href="OrderServlet" class="nav-item">
                    <i class="fas fa-utensils"></i>
                    Gọi món
                </a>
                <a href="InvoiceServlet" class="nav-item">
                    <i class="fas fa-receipt"></i>
                    Xuất hóa đơn
                </a>
                <a href="PaymentServlet" class="nav-item">
                    <i class="fas fa-credit-card"></i>
                    Thanh toán
                </a>
            </div>

            <button class="logout-btn" onclick="location.href = '<%= request.getContextPath()%>/LogoutServlet'">
                <i class="fas fa-sign-out-alt"></i>
                Đăng xuất
            </button>
        </div>

        <div class="content">
            <div class="welcome-section">
                <h1>Chào mừng <%= tenNhanVien%> <i class="fas fa-mug-hot"></i></h1>
                <p>Hệ thống quản lý quán cafe giúp bạn phục vụ khách hàng một cách chuyên nghiệp và hiệu quả. Dưới đây là các chức năng chính bạn có thể sử dụng:</p>
            </div>

            <!-- Bảng chức năng chính -->
            <div class="feature-board">
                <div class="feature-card" onclick="location.href = 'TableStatusServlet'">
                    <i class="fas fa-chair"></i>
                    <h3>Quản lý bàn</h3>
                    <p>Theo dõi và quản lý trạng thái các bàn trong quán, hỗ trợ đặt bàn và chuyển bàn cho khách hàng.</p>
                    <button class="btn">Truy cập</button>
                </div>

                <div class="feature-card" onclick="location.href = 'OrderServlet'">
                    <i class="fas fa-utensils"></i>
                    <h3>Gọi món</h3>
                    <p>Thêm món ăn, thức uống vào đơn hàng và quản lý các đơn hàng đang chờ phục vụ.</p>
                    <button class="btn">Truy cập</button>
                </div>

                <div class="feature-card" onclick="location.href = 'PaymentServlet'">
                    <i class="fas fa-credit-card"></i>
                    <h3>Thanh toán</h3>
                    <p>Xử lý thanh toán bằng nhiều phương thức và in hóa đơn cho khách hàng sau khi hoàn tất.</p>
                    <button class="btn">Truy cập</button>
                </div>

                <div class="feature-card" onclick="location.href = 'LastInvoiceServlet'">
                    <i class="fas fa-receipt"></i>
                    <h3>Hóa đơn</h3>
                    <p>Xem lịch sử giao dịch, tra cứu và in lại hóa đơn khi cần thiết.</p>
                    <button class="btn">Truy cập</button>
                </div>
            </div>
        </div>
    </body>
</html>