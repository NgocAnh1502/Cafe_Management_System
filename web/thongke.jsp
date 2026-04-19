<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    Double tongThu = (Double) request.getAttribute("tongThu");
    Double tongChi = (Double) request.getAttribute("tongChi");
    if (tongThu == null) {
        tongThu = 0.0;
    }
    if (tongChi == null) {
        tongChi = 0.0;
    }

    double doanhThu = tongThu - tongChi;
    DecimalFormat df = new DecimalFormat("#,###.##");

    // Dữ liệu món ăn bán chạy
    List<Map<String, Object>> topMonAn = (List<Map<String, Object>>) request.getAttribute("topMonAn");

    // Dữ liệu đánh giá nhân viên
    List<Map<String, Object>> danhSachNhanVien = (List<Map<String, Object>>) request.getAttribute("danhSachNhanVien");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thống kê thu chi quán cafe</title>
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2"></script>
        <style>
            :root {
                --coffee-dark: #4B2C20;
                --coffee-medium: #6F4E37;
                --coffee-light: #A38B6D;
                --coffee-cream: #E3C9A6;
                --coffee-milk: #F5E6D2;
                --wood-light: #D2B48C;
                --wood-dark: #8B5A2B;
                --green-accent: #7A9D54;
                --red-accent: #C45E4D;
                --bg-light: #FFF8F0;
                --text-dark: #3B3027;
                --text-medium: #5D534A;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: var(--bg-light);
                color: var(--text-dark);
                padding: 20px;
                line-height: 1.6;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
            }

            .dashboard-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 15px;
                border-bottom: 2px solid var(--coffee-cream);
            }

            .dashboard-title {
                color: var(--coffee-dark);
                margin: 0;
                font-size: 28px;
                font-weight: 600;
                letter-spacing: 0.5px;
                text-shadow: 1px 1px 2px rgba(75,44,32,0.1);
            }

            .back-button {
                background-color: var(--coffee-medium);
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 25px;
                cursor: pointer;
                text-decoration: none;
                font-weight: 500;
                transition: all 0.3s ease;
                display: inline-flex;
                align-items: center;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }

            .back-button:hover {
                background-color: var(--coffee-dark);
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            }

            .back-button::before {
                content: "←";
                margin-right: 8px;
            }

            .summary-card {
                background-color: white;
                border-radius: 10px;
                padding: 25px;
                margin-bottom: 30px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                border-top: 4px solid var(--coffee-cream);
                background: linear-gradient(to bottom, white 0%, var(--coffee-milk) 100%);
            }

            .summary-title {
                margin-top: 0;
                color: var(--coffee-dark);
                font-size: 22px;
                margin-bottom: 20px;
                position: relative;
                padding-bottom: 10px;
            }

            .summary-title::after {
                content: "";
                position: absolute;
                bottom: 0;
                left: 0;
                width: 50px;
                height: 3px;
                background-color: var(--wood-dark);
            }

            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
            }

            .stat-item {
                padding: 20px;
                background-color: var(--coffee-milk);
                border-radius: 8px;
                transition: all 0.3s ease;
                border-left: 4px solid transparent;
                box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            }

            .stat-item:nth-child(1) {
                border-left-color: var(--coffee-dark);
            }
            .stat-item:nth-child(2) {
                border-left-color: var(--red-accent);
            }
            .stat-item:nth-child(3) {
                border-left-color: var(--green-accent);
            }

            .stat-label {
                font-size: 14px;
                color: var(--text-medium);
                margin-bottom: 8px;
                font-weight: 500;
            }

            .stat-value {
                font-size: 24px;
                font-weight: 600;
                color: var(--coffee-dark);
                margin: 0;
            }

            .charts-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
                gap: 25px;
                margin-top: 20px;
            }

            .chart-card {
                background: linear-gradient(to bottom, white 0%, var(--coffee-milk) 100%);
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            }

            .chart-title {
                margin-top: 0;
                color: var(--coffee-dark);
                font-size: 18px;
                margin-bottom: 20px;
                font-weight: 600;
            }

            .chart-container {
                position: relative;
                height: 300px;
                width: 100%;
            }

            .employee-card {
                background: linear-gradient(to bottom, white 0%, var(--coffee-milk) 100%);
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                grid-column: span 1;
                margin-top: 25px;
            }

            .employee-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 15px;
            }

            .employee-table th {
                background-color: var(--coffee-medium);
                color: white;
                padding: 12px;
                text-align: left;
            }

            .employee-table td {
                padding: 10px 12px;
                border-bottom: 1px solid var(--coffee-cream);
            }

            .employee-table tr:hover {
                background-color: var(--coffee-milk);
            }

            .rating {
                display: flex;
                align-items: center;
            }

            .rating-stars {
                color: var(--wood-dark);
                margin-right: 8px;
            }

            .rating-value {
                font-weight: bold;
                color: var(--coffee-dark);
            }

            .employee-title {
                margin-top: 0;
                color: var(--coffee-dark);
                font-size: 18px;
                margin-bottom: 15px;
                font-weight: 600;
                position: relative;
                padding-bottom: 10px;
            }

            .employee-title::after {
                content: "";
                position: absolute;
                bottom: 0;
                left: 0;
                width: 50px;
                height: 3px;
                background-color: var(--wood-dark);
            }

            @media (max-width: 768px) {
                .charts-container {
                    grid-template-columns: 1fr;
                }

                .stats-grid {
                    grid-template-columns: 1fr 1fr;
                }
            }

            @media (max-width: 480px) {
                .stats-grid {
                    grid-template-columns: 1fr;
                }

                .dashboard-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 15px;
                }
            }
        </style>
        <style>
            .coffee-form {
                background-color: #f3ece7;
                border-radius: 10px;
                padding: 15px 20px;
                display: inline-block;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            }

            .coffee-form label {
                font-weight: bold;
                color: #5c3d2e;
                margin-right: 10px;
                font-size: 16px;
            }

            .coffee-select {
                background-color: #fff8f0;
                border: 1px solid #d3bfa4;
                border-radius: 6px;
                padding: 8px 12px;
                color: #5c3d2e;
                font-weight: 500;
                transition: 0.3s;
            }

            .coffee-select:hover {
                background-color: #f2e3d5;
                cursor: pointer;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <div class="dashboard-header">
                <form method="get" action="ThongKeServlet" class="coffee-form mb-4">
                    <label for="range">Xem dữ liệu trong:</label>
                    <select name="range" id="range" class="coffee-select" onchange="this.form.submit()">
                        <option value="7" <%= "7".equals(request.getParameter("range")) ? "selected" : ""%>>7 ngày gần nhất</option>
                        <option value="30" <%= request.getParameter("range") == null || "30".equals(request.getParameter("range")) ? "selected" : ""%>>30 ngày gần nhất</option>
                        <option value="60" <%= "60".equals(request.getParameter("range")) ? "selected" : ""%>>60 ngày gần nhất</option>
                        <option value="90" <%= "90".equals(request.getParameter("range")) ? "selected" : ""%>>90 ngày gần nhất</option>
                    </select>
                </form>

                <h1 class="dashboard-title">Thống Kê Quán Cafe</h1>
                <a href="Admin_dashboard.jsp" class="back-button">Quay lại trang quản lý</a>
            </div>

            <div class="summary-card">
                <h2 class="summary-title">Tổng quan doanh thu</h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-label">Tổng thu</div>
                        <div class="stat-value"><%= df.format(tongThu)%> ₫</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-label">Tổng chi</div>
                        <div class="stat-value"><%= df.format(tongChi)%> ₫</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-label">Lợi nhuận</div>
                        <div class="stat-value"><%= df.format(doanhThu)%> ₫</div>
                    </div>
                </div>
            </div>

            <div class="charts-container">
                <div class="chart-card">
                    <h3 class="chart-title">Phân bổ thu chi</h3>
                    <div class="chart-container">
                        <canvas id="pieChart"></canvas>
                    </div>
                </div>

                <div class="chart-card">
                    <h3 class="chart-title">So sánh thu chi</h3>
                    <div class="chart-container">
                        <canvas id="barChart"></canvas>
                    </div>
                </div>

                <div class="chart-card">
                    <h3 class="chart-title">Top 5 món bán chạy</h3>
                    <div class="chart-container">
                        <canvas id="topFoodChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="employee-card">
                <h3 class="employee-title">Đánh giá năng lực nhân viên</h3>
                <table class="employee-table">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Tên nhân viên</th>
                            <th>Số đơn phục vụ</th>
                            <th>Doanh thu</th>
                            <th>Đánh giá</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (danhSachNhanVien != null && !danhSachNhanVien.isEmpty()) {
                                for (int i = 0; i < danhSachNhanVien.size(); i++) {
                                    Map<String, Object> nhanVien = danhSachNhanVien.get(i);
                                    int soDon = (Integer) nhanVien.getOrDefault("soDon", 0);
                                    double doanhThuNV = (Double) nhanVien.getOrDefault("doanhThu", 0.0);
                                    double danhGia = (Double) nhanVien.getOrDefault("danhGia", 0.0);
                        %>
                        <tr>
                            <td><%= i + 1%></td>
                            <td><%= nhanVien.get("tenNhanVien")%></td>
                            <td><%= soDon%></td>
                            <td><%= df.format(doanhThuNV)%> ₫</td>
                            <td>
                                <div class="rating">
                                    <div class="rating-stars">
                                        <%
                                            int fullStars = (int) danhGia;
                                            boolean hasHalfStar = danhGia - fullStars >= 0.5;

                                            for (int j = 0; j < fullStars; j++) {
                                                out.print("★");
                                            }
                                            if (hasHalfStar) {
                                                out.print("½");
                                            }
                                            for (int j = fullStars + (hasHalfStar ? 1 : 0); j < 5; j++) {
                                                out.print("☆");
                                            }
                                        %>
                                    </div>
                                    <div class="rating-value"><%= String.format("%.1f", danhGia)%></div>
                                </div>
                            </td>
                        </tr>
                        <% }
                } else { %>
                        <tr>
                            <td colspan="5" style="text-align: center;">Không có dữ liệu nhân viên</td>
                        </tr>
                        <% }%>
                    </tbody>
                </table>
            </div>
        </div>

        <script>
            const chartColors = {
                revenue: '#6F4E37',
                expense: '#C45E4D',
                profit: '#7A9D54',
                secondary: '#A38B6D',
                background: '#FFF8F0',
                food1: '#8B5A2B',
                food2: '#A38B6D',
                food3: '#C45E4D',
                food4: '#7A9D54',
                food5: '#6F4E37'
            };

            // Pie Chart
            const pieCtx = document.getElementById('pieChart').getContext('2d');
            new Chart(pieCtx, {
                type: 'pie',
                data: {
                    labels: ['Tổng thu', 'Tổng chi'],
                    datasets: [{
                            data: [<%= tongThu%>, <%= tongChi%>],
                            backgroundColor: [chartColors.revenue, chartColors.expense],
                            borderColor: '#FFFFFF',
                            borderWidth: 2,
                            hoverOffset: 10
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                usePointStyle: true,
                                font: {
                                    family: "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif",
                                    size: 14
                                }
                            }
                        },
                        tooltip: {
                            backgroundColor: '#4B2C20',
                            callbacks: {
                                label: function (context) {
                                    let label = context.label || '';
                                    let value = context.raw || 0;
                                    let total = context.dataset.data.reduce((a, b) => a + b, 0);
                                    let percentage = Math.round((value / total) * 100);
                                    return `${label}: ${value.toLocaleString()} ₫ (${percentage}%)`;
                                }
                            }
                        },
                        datalabels: {
                            formatter: function (value, context) {
                                const total = context.chart.data.datasets[0].data.reduce((a, b) => a + b, 0);
                                const percentage = (value / total * 100).toFixed(1);
                                return percentage + '%';
                            },
                            color: '#3B3027',
                            font: {
                                weight: 'bold',
                                size: 14,
                                family: "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif"
                            }
                        }
                    }
                },
                plugins: [ChartDataLabels]
            });

            const barCtx = document.getElementById('barChart').getContext('2d');
            new Chart(barCtx, {
                type: 'bar',
                data: {
                    labels: ['Tổng thu', 'Tổng chi', 'Lợi nhuận'],
                    datasets: [{
                            label: 'Số tiền (₫)',
                            data: [<%= tongThu%>, <%= tongChi%>, <%= doanhThu%>],
                            backgroundColor: [
                                chartColors.revenue,
                                chartColors.expense,
                                chartColors.profit
                            ],
                            borderColor: '#FFFFFF',
                            borderWidth: 1,
                            borderRadius: 6
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0, 0, 0, 0.05)'
                            },
                            ticks: {
                                color: '#5D534A',
                                callback: function (value) {
                                    return value.toLocaleString() + ' ₫';
                                }
                            }
                        },
                        x: {
                            grid: {
                                display: false
                            },
                            ticks: {
                                color: '#5D534A'
                            }
                        }
                    },
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: '#4B2C20',
                            callbacks: {
                                label: function (context) {
                                    return context.raw.toLocaleString() + ' ₫';
                                }
                            }
                        }
                    }
                }
            });

            const topFoodCtx = document.getElementById('topFoodChart').getContext('2d');

            const topMonAnLabels = [];
            const topMonAnData = [];
            const backgroundColors = [
                chartColors.food1,
                chartColors.food2,
                chartColors.food3,
                chartColors.food4,
                chartColors.food5
            ];

            <%
                if (topMonAn != null && !topMonAn.isEmpty()) {
                    for (int i = 0; i < topMonAn.size(); i++) {
                        Map<String, Object> monAn = topMonAn.get(i);
            %>
    topMonAnLabels.push('<%= monAn.get("tenMon")%>');
    topMonAnData.push(<%= monAn.get("tongTien")%>);
            <%
                }
            } else {
            %>
            topMonAnLabels.push('Không có dữ liệu');
            topMonAnData.push(0);
            <%
                }
            %>

            new Chart(topFoodCtx, {
                type: 'bar',
                data: {
                    labels: topMonAnLabels,
                    datasets: [{
                            label: 'Doanh thu (₫)',
                            data: topMonAnData,
                            backgroundColor: backgroundColors,
                            borderColor: '#FFFFFF',
                            borderWidth: 1,
                            borderRadius: 6
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    indexAxis: 'y',
                    scales: {
                        x: {
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0, 0, 0, 0.05)'
                            },
                            ticks: {
                                color: '#5D534A',
                                callback: function (value) {
                                    return value.toLocaleString() + ' ₫';
                                }
                            }
                        },
                        y: {
                            grid: {
                                display: false
                            },
                            ticks: {
                                color: '#5D534A'
                            }
                        }
                    },
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: '#4B2C20',
                            callbacks: {
                                label: function (context) {
                                    return context.raw.toLocaleString() + ' ₫';
                                }
                            }
                        },
                        datalabels: {
                            display: false
                        }
                    }
                },
                plugins: [ChartDataLabels]
            });
        </script>
    </body>
</html>