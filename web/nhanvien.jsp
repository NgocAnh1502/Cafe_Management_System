<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.NhanVien" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    List<NhanVien> dsNV = (List<NhanVien>) request.getAttribute("dsNV");
    Locale locale = new Locale("vi", "VN");
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(locale);
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Nhân viên | Hệ thống Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
        <style>
            :root {
                --cafe-dark: #4B2C20;
                --cafe-medium: #6F4E37;
                --cafe-light: #A38B6D;
                --cafe-cream: #E3C9A6;
                --cafe-bg: #F5E6D2;
                --cafe-tan: #D2B48C;
                --cafe-accent: #8B5A2B;

                --success: #7A9D54;
                --danger: #C45E4D;
                --text-main: #5D534A;
                --text-dark: #3B3027;
                --bg-light: #FFF8F0;
            }

            body {
                background-color: var(--bg-light);
                font-family: 'Nunito', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                color: var(--text-main);
            }

            /* Card styles */
            .card {
                border: none;
                border-radius: 0.35rem;
                box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
                background-color: white;
            }

            .card-header {
                background-color: var(--cafe-cream);
                border-bottom: 1px solid var(--cafe-tan);
                padding: 1rem 1.35rem;
                font-weight: 600;
                color: var(--text-dark);
            }

            /* Table styles */
            .table-responsive {
                overflow-x: auto;
            }

            .table {
                margin-bottom: 0;
                color: var(--text-main);
            }

            .table th {
                padding: 1rem;
                font-size: 0.85rem;
                text-transform: uppercase;
                letter-spacing: 0.08em;
                border-bottom: 1px solid var(--cafe-tan);
                background-color: var(--cafe-cream);
                color: var(--text-dark);
            }

            .table td {
                padding: 1rem;
                vertical-align: middle;
                border-top: 1px solid var(--cafe-tan);
            }

            /* Badge styles */
            .badge {
                font-weight: 500;
                padding: 0.35em 0.65em;
                font-size: 0.75em;
                border-radius: 0.25rem;
            }

            /* Button styles */
            .btn-primary {
                background-color: var(--cafe-dark);
                border-color: var(--cafe-dark);
            }

            .btn-primary:hover {
                background-color: var(--text-dark);
                border-color: var(--text-dark);
            }

            .btn-success {
                background-color: var(--success);
                border-color: var(--success);
            }

            .btn-danger {
                background-color: var(--danger);
                border-color: var(--danger);
            }

            .btn-outline-primary {
                color: var(--cafe-dark);
                border-color: var(--cafe-dark);
            }

            .btn-outline-primary:hover {
                background-color: var(--cafe-dark);
                color: white;
            }

            .btn-outline-danger {
                color: var(--danger);
                border-color: var(--danger);
            }

            .btn-outline-danger:hover {
                background-color: var(--danger);
                color: white;
            }

            /* Employee specific styles */
            .avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background-color: var(--cafe-accent);
                color: white;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: bold;
                margin-right: 10px;
            }

            .employee-name {
                font-weight: 600;
                color: var(--text-dark);
            }

            .position-badge {
                background-color: var(--cafe-tan);
                color: var(--text-dark);
            }

            .salary-column {
                font-weight: 600;
                color: var(--cafe-medium);
                white-space: nowrap;
            }

            .salary-badge {
                background-color: var(--cafe-cream);
                color: var(--text-dark);
            }

            /* Search box */
            .search-box {
                position: relative;
            }

            .search-box i {
                position: absolute;
                top: 10px;
                left: 12px;
                color: var(--cafe-light);
                transition: color 0.3s;
            }

            .search-box input {
                padding-left: 2.5rem;
                border-radius: 0.35rem;
                border: 1px solid var(--cafe-tan);
                height: calc(1.5em + 0.75rem + 2px);
                background-color: white;
                transition: all 0.3s;
            }

            .search-box input:focus {
                border-color: var(--cafe-dark);
                box-shadow: 0 0 0 0.25rem rgba(75, 44, 32, 0.25);
            }

            .empty-state {
                padding: 3rem;
                text-align: center;
            }

            .empty-state i {
                font-size: 5rem;
                color: var(--cafe-tan);
                margin-bottom: 1rem;
            }

            /* Animations */
            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(10px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .table-row {
                animation: fadeIn 0.3s ease-out;
            }

            /* Utility classes */
            .text-primary {
                color: var(--cafe-dark) !important;
            }
            .bg-primary {
                background-color: var(--cafe-dark) !important;
            }
            .bg-info {
                background-color: var(--cafe-light) !important;
            }
            .bg-success {
                background-color: var(--success) !important;
            }
            .h1, .h3 {
                color: var(--text-dark);
            }
        </style>
    </head>
    <body>
        <div class="container-fluid py-4">
            <div class="d-sm-flex align-items-center justify-content-between mb-4">
                <h1 class="h3 mb-0 text-gray-800">
                    <i class="bi bi-people-fill text-primary"></i> Quản lý Nhân viên
                </h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="Admin_dashboard.jsp"><i class="bi bi-house-door"></i> Trang chủ</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Nhân viên</li>
                    </ol>
                </nav>
            </div>

            <!-- Card chính chứa bảng nhân viên -->
            <div class="card shadow mb-4">
                <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                    <h6 class="m-0 font-weight-bold text-primary">
                        <i class="bi bi-list-ul"></i> Danh sách nhân viên
                    </h6>
                    <div class="d-flex">
                        <div class="search-box me-3">
                            <i class="bi bi-search"></i>
                            <input type="text" id="searchInput" class="form-control form-control-sm" placeholder="Tìm kiếm theo tên nhân viên...">
                        </div>
                        <a href="form_nhanvien.jsp" class="btn btn-sm btn-primary">
                            <i class="bi bi-plus-lg"></i> Thêm mới
                        </a>
                    </div>
                </div>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>Nhân viên</th>
                                    <th>Thông tin</th>
                                    <th>Vị trí</th>
                                    <th>Lương cơ bản</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="employeeTableBody">
                                <% if (dsNV != null && !dsNV.isEmpty()) {
                                        for (NhanVien nv : dsNV) {
                                            String statusClass = "bg-success";
                                            String statusText = "Đang làm việc";
                                            String positionClass = nv.getViTri().equalsIgnoreCase("Quản lý") ? "bg-primary"
                                                    : nv.getViTri().equalsIgnoreCase("Nhân viên") ? "bg-info" : "";
                                %>
                                <tr class="table-row employee-row" data-name="<%= nv.getTenNV().toLowerCase()%>">
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="avatar">
                                                <%= nv.getTenNV().substring(0, 1).toUpperCase()%>
                                            </div>
                                            <div>
                                                <div class="employee-name"><%= nv.getTenNV()%></div>
                                                <small class="text-muted">ID: <%= nv.getMaNV()%></small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="mb-1"><i class="bi bi-telephone me-2"></i> <%= nv.getSdt()%></div>
                                        <div class="text-muted small"><i class="bi bi-geo-alt me-2"></i> <%= nv.getDiaChi()%></div>
                                    </td>
                                    <td>
                                        <span class="badge <%= positionClass%> text-white"><%= nv.getViTri()%></span>
                                    </td>
                                    <td class="salary-column">
                                        <span class="badge salary-badge">
                                            <%= currencyFormat.format(nv.getLuongCoBan())%>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge <%= statusClass%> text-white"><%= statusText%></span>
                                    </td>
                                    <td class="action-btns">
                                        <a href="EmployeeServlet?action=edit&maNV=<%= nv.getMaNV()%>" 
                                           class="btn btn-sm btn-outline-primary" 
                                           data-bs-toggle="tooltip" 
                                           title="Chỉnh sửa">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="EmployeeServlet?action=delete&maNV=<%= nv.getMaNV()%>" 
                                           class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?')"
                                           data-bs-toggle="tooltip"
                                           title="Xóa">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                                <% }
                            } else { %>
                                <tr>
                                    <td colspan="6">
                                        <div class="empty-state">
                                            <i class="bi bi-people"></i>
                                            <h5 class="text-muted">Không có nhân viên nào</h5>
                                            <p class="text-muted">Chưa có nhân viên nào trong hệ thống. Hãy thêm mới!</p>
                                            <a href="form_nhanvien.jsp" class="btn btn-primary">
                                                <i class="bi bi-plus-lg me-1"></i> Thêm nhân viên
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                                <% }%>
                            </tbody>
                        </table>
                        <div id="noResults" class="no-results" style="display: none;">
                            <i class="bi bi-exclamation-circle" style="font-size: 2rem;"></i>
                            <h5>Không tìm thấy nhân viên phù hợp</h5>
                            <p>Hãy thử lại với từ khóa tìm kiếm khác</p>
                        </div>
                    </div>
                </div>

                <!-- Footer với phân trang -->
                <div class="card-footer bg-white d-flex justify-content-between align-items-center py-3">
                    <div class="text-muted small">
                        Hiển thị <span class="font-weight-bold">1-<%= dsNV != null ? dsNV.size() : 0%></span> 
                        trong tổng số <span class="font-weight-bold"><%= dsNV != null ? dsNV.size() : 0%></span> nhân viên
                    </div>
                    <nav aria-label="Page navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item disabled">
                                <a class="page-link" href="#" tabindex="-1">Trước</a>
                            </li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item">
                                <a class="page-link" href="#">Sau</a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                               document.addEventListener('DOMContentLoaded', function () {
                                                   const tooltips = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
                                                           .map(function (el) {
                                                               return new bootstrap.Tooltip(el);
                                                           });

                                                   const searchInput = document.getElementById('searchInput');
                                                   if (searchInput) {
                                                       searchInput.focus();

                                                       // tìm kiếm
                                                       searchInput.addEventListener('input', function () {
                                                           const term = this.value.toLowerCase();
                                                           const rows = document.querySelectorAll('.employee-row');
                                                           let hasResults = false;

                                                           rows.forEach(row => {
                                                               const name = row.getAttribute('data-name');
                                                               if (name.includes(term)) {
                                                                   row.style.display = '';
                                                                   hasResults = true;
                                                               } else {
                                                                   row.style.display = 'none';
                                                               }
                                                           });

                                                           // Hiển thị thông báo khi không có kết quả
                                                           const noResults = document.getElementById('noResults');
                                                           noResults.style.display = (!hasResults && term.length > 0) ? 'block' : 'none';

                                                           // Ẩn empty state nếu có kết quả tìm kiếm
                                                           const emptyState = document.querySelector('.empty-state');
                                                           if (emptyState) {
                                                               emptyState.style.display = hasResults ? 'none' : 'block';
                                                           }
                                                       });

                                                       // Hiệu ứng focus cho search box
                                                       searchInput.addEventListener('focus', function () {
                                                           this.parentNode.querySelector('i').style.color = 'var(--cafe-dark)';
                                                       });

                                                       searchInput.addEventListener('blur', function () {
                                                           this.parentNode.querySelector('i').style.color = 'var(--cafe-light)';
                                                       });
                                                   }
                                               });
        </script>
    </body>
</html>