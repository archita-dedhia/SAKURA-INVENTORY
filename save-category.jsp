<%@ page import="java.sql.*" %>
<%
if(session == null || session.getAttribute("business") == null) {
    response.setStatus(HttpServletResponse.SC_FOUND);
    response.setHeader("Location", request.getContextPath() + "/index.jsp");
    return;
}
String business = (String) session.getAttribute("business");
String table = business.replaceAll("[^a-zA-Z]","_").toLowerCase()+"_categories";
String id = request.getParameter("id");
// Some JSPs write the literal string "null" into the hidden field when id is null — treat that as null
if (id != null && "null".equals(id)) { id = null; }
String name = request.getParameter("name");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
if(id == null || id.isEmpty()) {
    PreparedStatement ps = conn.prepareStatement("INSERT INTO "+table+" (name) VALUES (?)");
    ps.setString(1, name); ps.executeUpdate();
} else {
    PreparedStatement ps = conn.prepareStatement("UPDATE "+table+" SET name=? WHERE id=?");
    ps.setString(1, name); ps.setInt(2, Integer.parseInt(id)); ps.executeUpdate();
}
conn.close();
response.setStatus(HttpServletResponse.SC_FOUND);
response.setHeader("Location", request.getContextPath() + "/categories.jsp");
%>