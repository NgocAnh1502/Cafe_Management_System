<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, Model.Ban" %>
<%
    List<Ban> dsBan = (List<Ban>) request.getAttribute("dsBan");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý bàn | Coffee Master</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #6F4E37;
            --secondary-color: #C4A484;
            --available-color: #5B8C5A;
            --occupied-color: #C05555;
            --text-color: #333333;
            --light-gray: #F5F5F5;
            --card-size: 180px;
        }
        
        body {
            font-family: 'Roboto', sans-serif;
            background-color: var(--light-gray);
            color: var(--text-color);
            margin: 0;
            padding: 20px;
            line-height: 1.6;
            position: relative; 
        }
        
        .back-button-container {
            position: absolute;
            top: 30px;
            right: 30px;
            z-index: 1000;
        }
        
        .btn-back {
            display: inline-block;
            padding: 10px 20px;
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-weight: bold;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
            border: 2px solid #5a3e2b;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-back:hover {
            background-color: #5a3e2b;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        }
        
        .btn-back:active {
            transform: translateY(0);
        }
        
        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--secondary-color);
        }
        
        .header h1 {
            color: var(--primary-color);
            margin-bottom: 10px;
            font-size: 2.2rem;
        }
        
        .header p {
            color: var(--text-color);
            font-size: 1.1rem;
        }
        
        .status-indicator {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 25px;
        }
        
        .status-item {
            display: flex;
            align-items: center;
            font-size: 0.95rem;
        }
        
        .status-badge {
            width: 18px;
            height: 18px;
            border-radius: 50%;
            margin-right: 8px;
        }
        
        .table-grid {
            display: grid;
            grid-template-columns: repeat(4, var(--card-size));
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }
        
        .table-card {
            background: white;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            border-top: 4px solid transparent;
            width: var(--card-size);
            height: var(--card-size);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        
        .table-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
        }
        
        .table-number {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 5px;
        }
        
        .table-status {
            font-size: 0.9rem;
            padding: 5px 12px;
            border-radius: 20px;
            display: inline-block;
            margin-top: 8px;
            font-weight: 500;
            min-width: 100px;
        }
        
        .status-available {
            background-color: var(--available-color);
            color: white;
        }
        
        .status-occupied {
            background-color: var(--occupied-color);
            color: white;
        }
        
        .table-icon {
            font-size: 2rem;
            margin-bottom: 10px;
            color: var(--primary-color);
        }
        
        @media (max-width: 900px) {
            .table-grid {
                grid-template-columns: repeat(3, var(--card-size));
            }
        }
        
        @media (max-width: 700px) {
            .table-grid {
                grid-template-columns: repeat(2, var(--card-size));
            }
            
            .container {
                padding: 15px;
            }
            
            .header h1 {
                font-size: 1.8rem;
            }
            
            .back-button-container {
                top: 25px;
                right: 25px;
            }
            
            .btn-back {
                padding: 8px 16px;
                font-size: 0.9rem;
            }
        }
        
        @media (max-width: 480px) {
            .table-grid {
                grid-template-columns: var(--card-size);
            }
            
            .status-indicator {
                flex-direction: column;
                gap: 10px;
                align-items: center;
            }
            
            .back-button-container {
                top: 20px;
                right: 20px;
            }
            
            .btn-back {
                padding: 6px 12px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
    <div class="back-button-container">
        <a href="<%= contextPath %>/NV_dashboard.jsp" class="btn-back">
            <i class="fas fa-arrow-left"></i> Quay lại
        </a>
    </div>
    
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-coffee"></i> Quản lý bàn</h1>
            <p>Hệ thống theo dõi trạng thái bàn phục vụ</p>
        </div>
        
        <div class="status-indicator">
            <div class="status-item">
                <div class="status-badge" style="background-color: var(--available-color);"></div>
                <span>Bàn trống</span>
            </div>
            <div class="status-item">
                <div class="status-badge" style="background-color: var(--occupied-color);"></div>
                <span>Bàn đang phục vụ</span>
            </div>
        </div>
        
        <div class="table-grid">
            <% for (Ban b : dsBan) { %>
                <a href="<%= contextPath %>/OrderServlet?ban=<%= b.getSoBan() %>" style="text-decoration: none;">
                    <div class="table-card">
                        <div class="table-icon">
                            <i class="fas fa-<%= b.isDay() ? "users" : "coffee" %>"></i>
                        </div>
                        <div class="table-number">Bàn <%= b.getSoBan() %></div>
                        <div class="table-status <%= b.isDay() ? "status-occupied" : "status-available" %>">
                            <%= b.getTrangThai() %>
                        </div>
                    </div>
                </a>
            <% } %>
        </div>
    </div>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.table-card');
            
            cards.forEach(card => {
                card.addEventListener('mousedown', function() {
                    this.style.transform = 'translateY(2px)';
                });
                
                card.addEventListener('mouseup', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = '';
                });
                
                card.addEventListener('touchstart', function() {
                    this.classList.add('hover-effect');
                }, {passive: true});
                
                card.addEventListener('touchend', function() {
                    this.classList.remove('hover-effect');
                }, {passive: true});
            });
        });
    </script>
</body>
</html>