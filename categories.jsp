<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
if(session == null || session.getAttribute("business") == null) {
    response.setStatus(HttpServletResponse.SC_FOUND);
    response.setHeader("Location", request.getContextPath() + "/index.jsp");
    return;
}
String business = (String) session.getAttribute("business");
String table = business.replaceAll("[^a-zA-Z]","_").toLowerCase() + "_categories";
%>
<html><head><title>Categories</title>
<style>
body { 
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
    background: linear-gradient(135deg, #ffeef7 0%, #ffe6f2 50%, #ffd6e8 100%); 
    margin: 0; padding: 0; 
    min-height: 100vh;
}
.header { 
    background: linear-gradient(45deg, #ffb6c1, #ffc0cb, #ffb6c1); 
    border: 3px solid #ff69b4; 
    border-radius: 15px; 
    padding: 20px; 
    margin: 20px; 
    text-align: center;
    box-shadow: 0 4px 15px rgba(255, 105, 180, 0.3);
}
.header h2 { 
    color: #d81b60; 
    margin: 0; 
    font-size: 28px; 
    text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
}
.nav-buttons { 
    text-align: center; 
    margin: 25px; 
}
.nav-buttons a { 
    background: linear-gradient(45deg, #ff69b4, #ff1493); 
    color: white; 
    padding: 12px 20px; 
    text-decoration: none; 
    border-radius: 25px; 
    margin: 0 8px; 
    font-weight: bold;
    transition: all 0.3s ease;
    display: inline-block;
}
.nav-buttons a:hover { 
    background: linear-gradient(45deg, #ff1493, #ff69b4); 
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(255, 105, 180, 0.4);
}
.logout-btn { 
    background: linear-gradient(45deg, #ff5722, #e91e63) !important; 
}
.logout-btn:hover { 
    background: linear-gradient(45deg, #e91e63, #ff5722) !important; 
}
table { 
    margin: auto; 
    border-collapse: collapse; 
    background: linear-gradient(145deg, #ffffff, #fff8fc); 
    box-shadow: 0 8px 25px rgba(255, 105, 180, 0.2);
    border-radius: 15px;
    overflow: hidden;
}
th { 
    background: linear-gradient(45deg, #ff69b4, #ff1493); 
    color: white; 
    padding: 15px; 
    font-weight: bold;
    text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
}
td { 
    padding: 12px; 
    border-bottom: 1px solid #ffb6c1; 
}
tr:hover { 
    background: linear-gradient(45deg, #ffe6f2, #ffd6e8); 
}
.action-btn { 
    background: linear-gradient(45deg, #4CAF50, #45a049); 
    color: white; 
    padding: 8px 15px; 
    text-decoration: none; 
    border-radius: 20px; 
    margin: 0 3px; 
    font-weight: bold;
    transition: all 0.3s ease;
    display: inline-block;
}
.action-btn:hover { 
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(76, 175, 80, 0.4);
}
.delete-btn { 
    background: linear-gradient(45deg, #f44336, #d32f2f) !important; 
}
.delete-btn:hover { 
    background: linear-gradient(45deg, #d32f2f, #f44336) !important; 
    box-shadow: 0 4px 15px rgba(244, 67, 54, 0.4);
}
a:hover { opacity: 0.8; transform: translateY(-1px); transition: all 0.3s ease; }
input[type="submit"]:hover { opacity: 0.9; transform: translateY(-1px); transition: all 0.3s ease; }
</style>
</head>
<body>
<div class="header">
    <h2>Categories for <%= business %></h2>
</div>
<div class="nav-buttons">
<a href="category-form.jsp">Add Category</a> 
<a href="products.jsp">Products</a> 
<a href="#" onclick="logout();return false;" class="logout-btn">Logout</a>
</div>
<table border="1" width="80%">
<tr><th>ID</th><th>Name</th><th>Action</th></tr>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
con.createStatement().execute("CREATE TABLE IF NOT EXISTS "+table+" (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100))");
ResultSet rs = con.createStatement().executeQuery("SELECT * FROM "+table);
while(rs.next()) {
%>
<tr>
<td style="text-align:center;"><%=rs.getInt("id")%></td>
<td><%=rs.getString("name")%></td>
<td style="text-align:center;">
<a href="category-form.jsp?id=<%=rs.getInt("id")%>" class="action-btn">Edit</a> 
<a href="CategoryServlet?action=delete&id=<%=rs.getInt("id")%>" class="action-btn delete-btn" onclick="return confirm('Are you sure you want to delete this category?')">Delete</a>
</td>
</tr>
<% }
con.close();
%>
</table>
<jsp:include page="footer.jsp" />
</body></html>