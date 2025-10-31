import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {
    // Updated servlet to fix delete functionality
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("business") == null) {
            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader("Location", request.getContextPath() + "/index.jsp");
            return;
        }
        String business = ((String) session.getAttribute("business")).replaceAll("[^a-zA-Z]","_").toLowerCase();
        String table = business + "_products";
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        int qty = Integer.parseInt(request.getParameter("quantity"));
        double price = Double.parseDouble(request.getParameter("price"));
        int catid = Integer.parseInt(request.getParameter("category_id"));
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
            c.createStatement().execute("CREATE TABLE IF NOT EXISTS " + table + " (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), description TEXT, quantity INT, price DOUBLE, category_id INT)");
            if(id == null || id.isEmpty()) {
                PreparedStatement ps = c.prepareStatement("INSERT INTO "+table+" (name,description,quantity,price,category_id) VALUES (?,?,?,?,?)");
                ps.setString(1, name); ps.setString(2, desc); ps.setInt(3, qty); ps.setDouble(4, price); ps.setInt(5, catid);
                ps.executeUpdate();
            } else {
                PreparedStatement ps = c.prepareStatement("UPDATE "+table+" SET name=?, description=?, quantity=?, price=?, category_id=? WHERE id=?");
                ps.setString(1, name); ps.setString(2, desc); ps.setInt(3, qty); ps.setDouble(4, price); ps.setInt(5, catid); ps.setInt(6, Integer.parseInt(id));
                ps.executeUpdate();
            }
            c.close();
        } catch(Exception e) {}
        response.setStatus(HttpServletResponse.SC_FOUND);
        response.setHeader("Location", request.getContextPath() + "/products.jsp");
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("business") == null) {
            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader("Location", request.getContextPath() + "/index.jsp");
            return;
        }
        String business = ((String) session.getAttribute("business")).replaceAll("[^a-zA-Z]","_").toLowerCase();
        String table = business + "_products";
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        if("delete".equals(action) && id != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/sakura_inventory","root","123456");
                PreparedStatement ps = c.prepareStatement("DELETE FROM "+table+" WHERE id=?");
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
                c.close();
            } catch(Exception e) {}
        }
        response.setStatus(HttpServletResponse.SC_FOUND);
        response.setHeader("Location", request.getContextPath() + "/products.jsp");
    }
}
