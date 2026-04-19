<!DOCTYPE html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title data-i18n="login.pageTitle">Đăng nhập - Quản lý Cafe</title>
        <link rel="stylesheet" href="source_css/login_style.css">
    </head>
    <body>
        <!-- Nền chuyển động -->
        <div class="bg-image visible" id="bg1"></div>
        <div class="bg-image hidden" id="bg2"></div>

        <!-- Hộp đăng nhập -->
        <div class="login-box">
            <h2 id="title-text" data-i18n="login.systemTitle">QUẢN LÝ QUÁN CAFE</h2>
            <div class="brand" id="brand-text" data-i18n="login.brand">Quán cafe uống là mê</div>
            <div class="tagline" id="tagline-text" data-i18n="login.tagline">Đăng nhập để bắt đầu trải nghiệm</div>

            <form method="post" action="LoginServlet">
                <label for="username" data-i18n="login.usernameLabel">Tên đăng nhập / Số điện thoại</label>
                <input type="text" name="username" id="username" placeholder="Nhập tên đăng nhập" required>

                <label for="password" data-i18n="login.passwordLabel">Mật khẩu</label>
                <input type="password" name="password" id="password" placeholder="Nhập mật khẩu" required>

                <label for="role">Quyền truy cập</label>
                <select name="role" id="role" required>
                    <option value="Admin">Quản trị viên</option>
                    <option value="NhanVien">Nhân viên</option>
                </select>


                <input type="hidden" name="lang" id="lang" value="vi">

                <button type="submit" class="btn-login" id="submit-btn" data-i18n="login.submit">ĐĂNG NHẬP</button>
            </form>
        </div>

        <script src="source_js/login_script.js"></script>

        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

        <%
            String error = (String) session.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <script>
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi đăng nhập!',
                    text: '<%= error.replaceAll("'", "\\\\'")%>',
                    footer: '<a href="' + window.location.pathname + '">Đăng nhập lại</a>',
                    showClass: {
                        popup: 'animate__animated animate__shakeX'
                    }
                });
        </script>
        <%
                session.removeAttribute("error");
            }
        %>
    </body>
</html>