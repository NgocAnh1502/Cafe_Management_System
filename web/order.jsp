<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Order bàn số ${soBan} | Coffee House</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f9f5f0;
            color: #4b3621;
        }
        .navbar-custom {
            background-color: #6F4E37;
        }
        .btn-coffee {
            background-color: #6F4E37;
            color: white;
            border-color: #4B3621;
        }
        .btn-coffee:hover {
            background-color: #4B3621;
            color: white;
        }
        .form-section {
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(111, 78, 55, 0.1);
        }
        .required-field::after {
            content: " *";
            color: #dc3545;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .menu-card {
            border: 1px solid #E6D5C3;
            border-radius: 8px;
            background: white;
            transition: 0.3s;
        }
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(111, 78, 55, 0.2);
        }
        .menu-img {
            width: 100%;
            height: 120px;
            object-fit: cover;
        }
        .menu-body {
            padding: 12px;
        }
        .menu-title {
            font-weight: 600;
            color: #4B3621;
        }
        .menu-price {
            color: #6F4E37;
            font-weight: bold;
        }
        .quantity-input {
            width: 60px;
            margin-top: 10px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 5px;
        }

        .selected-items {
            background: white;
            border-radius: 8px;
            padding: 20px;
            margin-top: 30px;
            box-shadow: 0 2px 10px rgba(111, 78, 55, 0.1);
        }
        .selected-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }
        .selected-item-name {
            font-weight: 500;
        }
        .selected-item-price {
            color: #6F4E37;
        }
        .total-section {
            font-weight: bold;
            margin-top: 10px;
            padding-top: 10px;
            border-top: 2px solid #6F4E37;
        }
        .vip-discount {
            color: #d32f2f;
            font-weight: bold;
        }
        .discount-info {
            color: #28a745;
            font-weight: 500;
        }

        .history-total {
            font-weight: bold;
            background-color: #f8f9fa;
        }
        .vip-discount-row {
            color: #d32f2f;
            font-weight: bold;
        }
        .final-total-row {
            color: #28a745;
            font-weight: bold;
            font-size: 1.1em;
        }
        .vip-badge-history {
            background-color: #ffd700;
            color: #000;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 0.9em;
            margin-left: 10px;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom mb-4">
        <div class="container">
            <a class="navbar-brand" href="#"><i class="bi bi-cup-hot-fill"></i> Coffee House</a>
            <span class="navbar-text ms-auto">Bàn số: <strong>${soBan}</strong></span>
        </div>
    </nav>

    <div class="container py-4">
        <div class="form-section">
            <form action="OrderServlet" method="post" id="orderForm">
                <input type="hidden" name="soBan" value="${soBan}">

                <div class="row mb-4">
                    <div class="col-md-4">
                        <label class="form-label">Tên nhân viên</label>
                        <input type="text" class="form-control" name="tenNhanVien" value="${sessionScope.tenNV}" readonly>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label required-field">Tên khách hàng</label>
                        <input type="text" class="form-control" name="tenKH" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label required-field">Số điện thoại</label>
                        <input type="tel" class="form-control" name="sdtKH" required>
                    </div>
                </div>

                <div class="form-check mb-3">
                    <input type="checkbox" class="form-check-input" id="vip" name="vip" value="true" onchange="applyVipDiscount()">
                    <label class="form-check-label" for="vip">Khách VIP</label>
                    <span class="vip-discount">(Giảm ngay 10%)</span>
                </div>

                <h5 class="mb-3"><i class="bi bi-menu-button-wide"></i> Chọn món</h5>
                <div class="menu-grid">
                    <c:forEach items="${dsMenu}" var="m">
                        <div class="menu-card">
                            <img src="${pageContext.request.contextPath}/${m.hinhAnh}" alt="${m.tenMon}" class="menu-img">
                            <div class="menu-body">
                                <h6 class="menu-title">${m.tenMon}</h6>
                                <div class="menu-price"><fmt:formatNumber value="${m.gia}" pattern="#,###"/>đ</div>
                                <input type="number" class="quantity-input" min="0" value="0"
                                       name="soluong_${m.maMon}" id="quantity_${m.maMon}" onchange="updateSelectedItems()">
                                <input type="hidden" name="tenMon_${m.maMon}" value="${m.tenMon}">
                                <input type="hidden" name="gia_${m.maMon}" value="${m.gia}">
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div class="selected-items">
                    <h5><i class="bi bi-cart-check"></i> Món đã chọn</h5>
                    <div id="selectedItemsList">
                        <p class="text-muted">Chưa có món nào được chọn</p>
                    </div>
                    <div id="totalAmount" style="display: none;">
                        <div class="selected-item">
                            <span>Tổng cộng:</span>
                            <span id="subtotalValue">0</span>đ
                        </div>
                        <div id="discountSection" style="display: none;">
                            <div class="selected-item discount-info">
                                <span>Giảm VIP (10%):</span>
                                <span id="discountValue">0</span>đ
                            </div>
                        </div>
                        <div class="selected-item total-section">
                            <strong>Tổng thanh toán:</strong>
                            <strong id="finalTotalValue">0</strong>đ
                        </div>
                    </div>
                </div>

                <div class="text-end mt-4">
                    <button type="reset" class="btn btn-outline-danger me-2" onclick="resetSelectedItems()">
                        <i class="bi bi-x-circle"></i> Nhập lại
                    </button>
                    <button type="submit" class="btn btn-coffee">
                        <i class="bi bi-check-circle"></i> Xác nhận Order
                    </button>
                    <a href="NV_dashboard.jsp" class="btn btn-secondary ms-2">
                        <i class="bi bi-arrow-left-circle"></i> Quay lại
                    </a>
                </div>
            </form>
        </div>

        <div class="mt-5">
            <h5><i class="bi bi-clock-history"></i> Lịch sử Order</h5>
            
            <!-- Hiển thị thông báo VIP nếu có -->
            <c:if test="${isVip}">
                <div class="alert alert-warning mb-3">
                    <i class="bi bi-star-fill"></i> Khách hàng VIP được giảm 10% tổng hóa đơn
                </div>
            </c:if>
            
            <c:choose>
                <c:when test="${not empty lichSuOrder}">
                    <table class="table table-striped mt-3">
                        <thead>
                            <tr>
                                <th>Tên món</th>
                                <th>Số lượng</th>
                                <th>Thành tiền (VNĐ)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${lichSuOrder}" var="item">
                                <tr>
                                    <td>${item[0]}</td>
                                    <td>${item[1]}</td>
                                    <td><fmt:formatNumber value="${item[2]}" pattern="#,###"/>đ</td>
                                </tr>
                            </c:forEach>
                            
                            <!-- Dòng tổng tiền -->
                            <tr class="history-total">
                                <td colspan="2" class="text-end">
                                    <strong>Tổng tiền:</strong>
                                    <c:if test="${isVip}">
                                        <span class="vip-badge-history">VIP</span>
                                    </c:if>
                                </td>
                                <td><fmt:formatNumber value="${tongTien}" pattern="#,###"/>đ</td>
                            </tr>
                            
                                                        </tr>
                        </tbody>
                    </table>
                </c:when>
                
                <c:otherwise>
                    <div class="alert alert-info mt-3">
                        <i class="bi bi-info-circle"></i> Chưa có món nào được gọi cho bàn này.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script>
        function updateSelectedItems() {
            const selectedItemsList = document.getElementById('selectedItemsList');
            let selectedItems = [];
            let hasItems = false;

            document.querySelectorAll('.menu-card').forEach(card => {
                const input = card.querySelector('.quantity-input');
                const quantity = parseInt(input.value);
                if (quantity > 0) {
                    hasItems = true;
                    const name = card.querySelector('.menu-title').textContent;
                    const price = parseFloat(card.querySelector('input[name^="gia_"]').value);
                    const subtotal = price * quantity;
                    selectedItems.push({name: name, quantity: quantity, subtotal: subtotal});
                }
            });

            if (hasItems) {
                let html = '';
                selectedItems.forEach(item => {
                    html += `
                        <div class="selected-item">
                            <span class="selected-item-name">${item.name} x${item.quantity}</span>
                            <span class="selected-item-price">${item.subtotal.toLocaleString()}đ</span>
                        </div>
                    `;
                });
                selectedItemsList.innerHTML = html;
            } else {
                selectedItemsList.innerHTML = '<p class="text-muted">Chưa có món nào được chọn</p>';
            }

            updateTotalDisplay();
        }

        function applyVipDiscount() {
            updateTotalDisplay();
        }

        function updateTotalDisplay() {
            const isVip = document.getElementById('vip').checked;
            const discountSection = document.getElementById('discountSection');
            const discountValue = document.getElementById('discountValue');
            const finalTotalValue = document.getElementById('finalTotalValue');
            const subtotalValue = document.getElementById('subtotalValue');
            const totalAmountDiv = document.getElementById('totalAmount');

            let subtotal = 0;
            document.querySelectorAll('.menu-card').forEach(card => {
                const input = card.querySelector('.quantity-input');
                const quantity = parseInt(input.value);
                if (quantity > 0) {
                    const price = parseFloat(card.querySelector('input[name^="gia_"]').value);
                    subtotal += price * quantity;
                }
            });

            subtotalValue.textContent = subtotal.toLocaleString();

            if (isVip && subtotal > 0) {
                const discount = subtotal * 0.1;
                const finalAmount = subtotal - discount;
                
                discountValue.textContent = discount.toLocaleString();
                finalTotalValue.textContent = finalAmount.toLocaleString();
                discountSection.style.display = 'block';
            } else {
                finalTotalValue.textContent = subtotal.toLocaleString();
                discountSection.style.display = 'none';
            }

            if (subtotal > 0) {
                totalAmountDiv.style.display = 'block';
            } else {
                totalAmountDiv.style.display = 'none';
            }
        }

        function resetSelectedItems() {
            document.querySelectorAll('.quantity-input').forEach(input => {
                input.value = 0;
            });
            document.getElementById('vip').checked = false;
            updateSelectedItems();
        }

        document.getElementById('orderForm').addEventListener('submit', function (e) {
            let hasItems = false;
            document.querySelectorAll('.quantity-input').forEach(input => {
                if (parseInt(input.value) > 0)
                    hasItems = true;
            });
            if (!hasItems) {
                e.preventDefault();
                alert("Vui lòng chọn ít nhất 1 món với số lượng > 0.");
            }
        });

        // Khi trang tải xong, kiểm tra xem có phải VIP không
        document.addEventListener('DOMContentLoaded', function() {
            <c:if test="${isVip}">
                // Tự động tích vào checkbox VIP nếu là khách VIP
                document.getElementById('vip').checked = true;
                applyVipDiscount();
            </c:if>
            
            // Khởi tạo hiển thị món đã chọn
            updateSelectedItems();
        });
    </script>

</body>
</html>