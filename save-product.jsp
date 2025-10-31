<%@ page import="java.sql.*" %>
<%
// Ensure user is logged in; if not, send a 302 Location header to index
if(session == null || session.getAttribute("business") == null) {
    response.setStatus(HttpServletResponse.SC_FOUND);
    response.setHeader("Location", request.getContextPath() + "/index.jsp");
    return;
}
String business = (String) session.getAttribute("business");
String table = business.replaceAll("[^a-zA-Z]","_").toLowerCase()+"_products";
String id = request.getParameter("id");
// Normalize possible literal "null" value coming from hidden inputs
if (id != null && "null".equals(id)) { id = null; }
String name = request.getParameter("name");
String desc = request.getParameter("description");
String qtyParam = request.getParameter("quantity");
String priceParam = request.getParameter("price");
String catParam = request.getParameter("category_id");
int qty = (qtyParam == null || qtyParam.isEmpty() || "null".equals(qtyParam)) ? 0 : Integer.parseInt(qtyParam);
double price = (priceParam == null || priceParam.isEmpty() || "null".equals(priceParam)) ? 0.0 : Double.parseDouble(priceParam);
int catid = (catParam == null || catParam.isEmpty() || "null".equals(catParam)) ? 0 : Integer.parseInt(catParam);
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
// Ensure the product table has a category_id column (some older installs may lack it)
try{
    conn.createStatement().execute("ALTER TABLE "+table+" ADD COLUMN IF NOT EXISTS category_id INT");
}catch(Exception _e){
    // ignore - if ALTER is not supported or fails, let the later INSERT surface the proper error
}
if(id == null || id.isEmpty()) {
    PreparedStatement ps = conn.prepareStatement("INSERT INTO "+table+" (name,description,quantity,price,category_id) VALUES (?,?,?,?,?)");
    ps.setString(1, name); ps.setString(2, desc); ps.setInt(3, qty); ps.setDouble(4, price); ps.setInt(5, catid); ps.executeUpdate();
} else {
    PreparedStatement ps = conn.prepareStatement("UPDATE "+table+" SET name=?,description=?,quantity=?,price=?,category_id=? WHERE id=?");
    ps.setString(1, name); ps.setString(2, desc); ps.setInt(3, qty); ps.setDouble(4, price); ps.setInt(5, catid); ps.setInt(6, Integer.parseInt(id)); ps.executeUpdate();
}
conn.close();
response.setStatus(HttpServletResponse.SC_FOUND);
response.setHeader("Location", request.getContextPath() + "/products.jsp");
%>