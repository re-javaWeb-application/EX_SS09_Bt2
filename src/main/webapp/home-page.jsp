<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RikkeiMall - Trang Chủ</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 600px;
            text-align: center;
        }
        
        h1 {
            color: #333;
            margin-bottom: 20px;
            font-size: 28px;
        }
        
        .message {
            background: #f0f4ff;
            border-left: 4px solid #667eea;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 30px;
            font-size: 18px;
            color: #667eea;
            font-weight: 500;
        }
        
        .products {
            text-align: left;
            margin-top: 30px;
        }
        
        .products h2 {
            color: #333;
            margin-bottom: 15px;
            font-size: 20px;
        }
        
        .product-list {
            list-style: none;
        }
        
        .product-list li {
            padding: 10px;
            margin: 5px 0;
            background: #f9f9f9;
            border-radius: 5px;
            border-left: 3px solid #667eea;
        }
        
        .footer {
            margin-top: 30px;
            color: #999;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🛍️ RikkeiMall</h1>
        
        <div class="message">
            ${msg}
        </div>
        
        <div class="products">
            <h2>📦 Sản Phẩm Nổi Bật</h2>
            <ul class="product-list">
                <li>💻 Laptop Gaming - 15.000.000đ</li>
                <li>📱 Smartphone Pro - 8.000.000đ</li>
                <li>🎧 Tai Nghe Không Dây - 2.000.000đ</li>
                <li>⌚ Smartwatch - 3.000.000đ</li>
                <li>📷 Camera 4K - 5.000.000đ</li>
            </ul>
        </div>
        
        <div class="footer">
            <p>RikkeiMall © 2026 | Mua Sắm Thông Minh, Tiết Kiệm Thời Gian</p>
        </div>
    </div>
</body>
</html>
