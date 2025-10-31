<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
String dbError = null;
java.util.List<String[]> businessList = new java.util.ArrayList<>();
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory", "root", "123456");
    PreparedStatement ps = conn.prepareStatement(
        "SELECT business_name, email FROM users WHERE role='admin'");
    ResultSet rs = ps.executeQuery();
    while(rs.next()) {
        String business = rs.getString("business_name");
        String email = rs.getString("email");
        businessList.add(new String[]{business, email});
    }
    conn.close();
} catch(Exception e) {
    dbError = e.getMessage();
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sakura Inventory</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #ffeef7 0%, #ffe6f2 50%, #ffd6e8 100%); 
            margin: 0; padding: 0; 
            min-height: 100vh;
        }
        .header { 
            border: 3px solid #ff69b4; 
            display: flex; 
            justify-content: space-between; 
            align-items: center;
            background: linear-gradient(45deg, #ffb6c1, #ffc0cb, #ffb6c1); 
            padding: 20px 30px; 
            box-shadow: 0 4px 15px rgba(255, 105, 180, 0.3);
        }
        .header h1 { 
            color: #d81b60; 
            margin: 0; 
            font-size: 28px; 
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            font-weight: bold;
        }
        .about-link { 
            color: #d81b60; 
            text-decoration: none; 
            font-weight: bold;
            padding: 8px 16px;
            border: 2px solid #d81b60;
            border-radius: 20px;
            transition: all 0.3s ease;
        }
        .about-link:hover { 
            background: #d81b60; 
            color: white; 
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(216, 27, 96, 0.3);
        }
        .container { 
            width: 75%; 
            margin: 50px auto; 
            border: 4px solid #ff69b4; 
            border-radius: 25px; 
            background: linear-gradient(145deg, #ffffff, #fff8fc); 
            text-align: center; 
            padding: 40px; 
            box-shadow: 0 8px 25px rgba(255, 105, 180, 0.2);
        }
        .business-row { 
            border-bottom: 2px solid #ffb6c1; 
            padding: 30px; 
            font-size: 24px; 
            cursor: pointer; 
            transition: all 0.3s ease;
            border-radius: 15px;
            margin: 10px 0;
        }
        .business-row:hover { 
            background: linear-gradient(45deg, #ffe6f2, #ffd6e8); 
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255, 105, 180, 0.3);
        }
        .business-row:last-child { border-bottom: none; }
        #popup { 
            display:none; 
            position:fixed; 
            top:0; 
            left:0; 
            width:100%; 
            height:100%; 
            background:rgba(255, 105, 180, 0.8); 
            backdrop-filter: blur(5px);
        }
        #popup-content { 
            background: linear-gradient(145deg, #ffffff, #fff8fc); 
            border: 3px solid #ff69b4; 
            width: 380px; 
            margin: 200px auto; 
            border-radius: 20px; 
            padding: 35px; 
            text-align:center; 
            box-shadow: 0 10px 30px rgba(255, 105, 180, 0.4);
        }
        input[type=password], input[type=submit] { 
            padding: 12px; 
            width: 85%; 
            border: 2px solid #ffb6c1; 
            border-radius: 10px; 
            margin-top: 15px; 
            font-size: 16px;
        }
        input[type=submit] { 
            background: linear-gradient(45deg, #ff69b4, #ff1493); 
            border: none; 
            cursor: pointer; 
            color: white;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        input[type=submit]:hover { 
            background: linear-gradient(45deg, #ff1493, #ff69b4); 
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 105, 180, 0.4);
        }
        button { 
            background: linear-gradient(45deg, #ffb6c1, #ffc0cb); 
            border: 2px solid #ff69b4; 
            color: #d81b60; 
            cursor: pointer; 
            margin-top: 15px; 
            padding: 10px 20px;
            border-radius: 15px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        button:hover {
            background: linear-gradient(45deg, #ffc0cb, #ffb6c1);
            transform: translateY(-2px);
        }
        .about-section {
            background: linear-gradient(145deg, #fff8fc, #ffe6f2);
            border: 3px solid #ff69b4;
            border-radius: 20px;
            padding: 30px;
            margin: 40px auto;
            width: 75%;
            box-shadow: 0 6px 20px rgba(255, 105, 180, 0.2);
        }
    </style>
</head>
<body>

<div class="header">
    <h1>🌸Sakura Inventory</h1>
    <a href="#about" class="about-link">About Us</a>
</div>

<% if (dbError != null) { %>
    <div style="margin:25px auto;color:#b71c1c;font-weight:bold;background:#ffebee;border:1px solid #c2185b;border-radius:7px;padding:10px;width:60%;">
        Could not connect to the database. Business list cannot be shown.<br>
        <small><%= dbError %></small>
    </div>
<% } %>

<div class="container">
    <h2 style="color:#d81b60; font-size: 32px; margin-bottom: 30px;">Choose Your Business</h2>
    <% if(businessList.isEmpty() && dbError == null) { %>
        <p style="color:#ff69b4; font-size: 18px;">No businesses found. Please add business admin records in the database.</p>
    <% } %>
    <% for (String[] b : businessList) { %>
        <div class="business-row" onclick="openLoginPopup('<%= b[1] %>', '<%= b[0] %>')">
            <span style="color:#d81b60;font-weight:bold; font-size: 26px;"><%= b[0] %></span>
        </div>
    <% } %>
</div>

<div id="popup">
    <div id="popup-content">
        <h3 id="popup-title"></h3>
        <form action="AuthServlet" method="POST">
            <input type="hidden" name="action" value="login">
            <input type="hidden" id="emailField" name="email">
            <input type="password" name="password" placeholder="Enter Password" required><br>
            <input type="submit" value="Login">
        </form>
        <button onclick="closePopup()">Cancel</button>
    </div>
</div>

<div id="about" class="about-section">
    <h3 style="color:#d81b60; font-size: 28px; margin-bottom: 20px;">About Sakura Inventory</h3>
    <p style="color:#ff69b4; font-size: 18px; line-height: 1.6;">Welcome to the most beautiful inventory management system!<br>
    This elegant platform lets multiple business owners manage their own inventory with style and sophistication. 
    Designed with care and attention to detail, Sakura Inventory brings you a delightful experience in managing your business.</p>
</div>

<script>
function openLoginPopup(email, businessName){
    document.getElementById("popup").style.display = "block";
    document.getElementById("popup-title").innerText = businessName + " Login";
    document.getElementById("emailField").value = email;
}
function closePopup(){
    document.getElementById("popup").style.display = "none";
}
</script>

<jsp:include page="footer.jsp" />
</body>
</html>
