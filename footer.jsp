<%@ page import="java.sql.*,jakarta.servlet.http.*" %>
<%
HttpSession s = request.getSession(false);
String business = "";
if(s != null && s.getAttribute("business") != null){
    business = (String)s.getAttribute("business");
}
String contact = ""; 
String website = "";
if(s != null && s.getAttribute("business") != null){
    // load basic contact & website details if stored in users table
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
        PreparedStatement ps = c.prepareStatement("SELECT website,contact FROM users WHERE business_name=?");
        ps.setString(1, business);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            website = rs.getString("website") != null ? rs.getString("website") : "";
            contact = rs.getString("contact") != null ? rs.getString("contact") : "";
        }
        try { rs.close(); } catch(Exception _e) {}
        try { ps.close(); } catch(Exception _e) {}
        try { c.close(); } catch(Exception _e) {}
    } catch(Exception _e) {
        // ignore footer DB errors to avoid breaking pages if users table lacks optional columns
    }
}
%>
<footer style="background: linear-gradient(45deg, #ffb6c1, #ffc0cb, #ffb6c1); text-align:center; margin-top:40px; padding:20px 0; border-top:3px solid #ff69b4; border-bottom:3px solid #ff69b4; box-shadow: 0 -4px 15px rgba(255, 105, 180, 0.3);">
    <div style="font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;">
        <b style="color:#d81b60; font-size: 18px; text-shadow: 1px 1px 2px rgba(0,0,0,0.1);">
        <%= (business==null || business.isEmpty()) ? "Sakura Inventory" : business %>
        </b>
        <br><span style="color:#ff69b4; font-size: 16px;">Managed with love using Sakura System</span><br>
        <% if(!website.isEmpty()){ %>
            <a href="<%= website %>" target="_blank" style="color:#d81b60;text-decoration:none; font-weight: bold;"><%= website %></a><br>
        <% } %>
        <% if(!contact.isEmpty()){ %>
            <span style="color:#ff69b4; font-weight: bold;">Contact: <%= contact %></span><br>
        <% } %>
        <small style="color:#d81b60; font-size: 14px;">© 2025 Sakura Inventory. All Rights Reserved.</small>
    </div>
</footer>
<!-- Hidden logout form + helper script: uses POST to call AuthServlet?action=logout -->
<form id="logoutForm" action="AuthServlet" method="post" style="display:none;">
    <input type="hidden" name="action" value="logout" />
</form>
<script>
function logout(){
    if(confirm('Are you sure you want to logout?')) {
        var f = document.getElementById('logoutForm');
        if(f) f.submit();
    }
}
</script>
