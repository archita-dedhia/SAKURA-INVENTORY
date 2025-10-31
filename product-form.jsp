<%@ page import="java.sql.*,jakarta.servlet.http.*" %>
<%
HttpSession s=request.getSession(false);
if(s==null){
	response.setStatus(HttpServletResponse.SC_FOUND);
	response.setHeader("Location", request.getContextPath() + "/index.jsp");
	return;
}
String business=(String)s.getAttribute("business");
String t=business.replaceAll("[^a-zA-Z]","_").toLowerCase()+"_products";
String c=business.replaceAll("[^a-zA-Z]","_").toLowerCase()+"_categories";
String id=request.getParameter("id");
String name="",desc="";
int qty=0;double price=0.0;
int catid=0;
if(id!=null&&!id.isEmpty()){
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
PreparedStatement ps=conn.prepareStatement("SELECT * FROM "+t+" WHERE id=?");
ps.setInt(1,Integer.parseInt(id));
ResultSet rs=ps.executeQuery();
if(rs.next()){name=rs.getString("name");desc=rs.getString("description");qty=rs.getInt("quantity");price=rs.getDouble("price");catid=rs.getInt("category_id");}
conn.close();
}
%>
<html><head><title>Product Form</title>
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
.form-container { 
    width: 60%; 
    margin: 30px auto; 
    background: linear-gradient(145deg, #ffffff, #fff8fc); 
    border: 3px solid #ff69b4; 
    border-radius: 20px; 
    padding: 40px; 
    text-align: center; 
    box-shadow: 0 8px 25px rgba(255, 105, 180, 0.2);
}
.form-group { 
    margin-bottom: 20px; 
    text-align: left;
}
.form-group label { 
    display: block; 
    margin-bottom: 8px; 
    font-weight: bold; 
    color: #d81b60; 
    font-size: 16px;
}
.form-group input, .form-group select, .form-group textarea { 
    width: 100%; 
    padding: 12px; 
    border: 2px solid #ffb6c1; 
    border-radius: 10px; 
    font-size: 16px;
    transition: all 0.3s ease;
}
.form-group input:focus, .form-group select:focus, .form-group textarea:focus { 
    outline: none; 
    border-color: #ff69b4; 
    box-shadow: 0 0 10px rgba(255, 105, 180, 0.3);
}
.submit-btn { 
    background: linear-gradient(45deg, #ff69b4, #ff1493); 
    color: white; 
    border: none; 
    padding: 15px 30px; 
    border-radius: 25px; 
    cursor: pointer; 
    font-size: 18px; 
    font-weight: bold;
    transition: all 0.3s ease;
    margin-top: 20px;
}
.submit-btn:hover { 
    background: linear-gradient(45deg, #ff1493, #ff69b4); 
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(255, 105, 180, 0.4);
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
a:hover { opacity: 0.8; transform: translateY(-1px); transition: all 0.3s ease; }
input[type="submit"]:hover { opacity: 0.9; transform: translateY(-1px); transition: all 0.3s ease; }
</style>
</head>
<body>
<div class="header">
    <h2>Product Form - <%=business%></h2>
</div>
<form action="save-product.jsp" method="post" class="form-container">
<input type="hidden" name="id" value="<%=id%>">
<div class="form-group">
<label>Product Name:</label>
<input type="text" name="name" value="<%=name%>" required>
</div>
<div class="form-group">
<label>Description:</label>
<textarea name="description" rows="3"><%=desc%></textarea>
</div>
<div class="form-group">
<label>Category:</label>
<select name="category_id">
<option value="">Select Category</option>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
ResultSet r=con.createStatement().executeQuery("SELECT * FROM "+c);
while(r.next()){
String sel=(r.getInt("id")==catid)?"selected":"";
%><option value="<%=r.getInt("id")%>" <%=sel%>><%=r.getString("name")%></option>
<%}con.close();%>
</select>
</div>
<div class="form-group">
<label>Quantity:</label>
<input type="number" name="quantity" value="<%=qty%>" required>
</div>
<div class="form-group">
<label>Price:</label>
<input type="number" step="0.01" name="price" value="<%=price%>" required>
</div>
<input type="submit" value="Save Product" class="submit-btn">
</form>
<div class="nav-buttons">
<a href="products.jsp">Back to Products</a> 
<a href="categories.jsp">Categories</a> 
<a href="#" onclick="logout();return false;" class="logout-btn">Logout</a>
</div>
<jsp:include page="footer.jsp" />
</body></html>
