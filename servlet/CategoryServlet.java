import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/CategoryServlet")
public class CategoryServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/sakura_inventory";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "123456";

    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found!", e);
        }
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("business") == null) {
            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader("Location", request.getContextPath() + "/index.jsp?error=LoginRequired");
            return;
        }

        String business = ((String) session.getAttribute("business")).replaceAll("[^a-zA-Z]", "_").toLowerCase();
        String tableName = business + "_categories";

        String id = request.getParameter("id");
        String categoryName = request.getParameter("name");

        if (categoryName == null || categoryName.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader("Location", request.getContextPath() + "/categories.jsp?error=CategoryNameRequired");
            return;
        }

        try (Connection conn = getConnection()) {
            // Create table if not exists
            Statement s = conn.createStatement();
            s.execute("CREATE TABLE IF NOT EXISTS " + tableName + " (" +
                      "id INT AUTO_INCREMENT PRIMARY KEY, " +
                      "name VARCHAR(100))");

            if (id == null || id.isEmpty()) {
                PreparedStatement ps = conn.prepareStatement("INSERT INTO " + tableName + " (name) VALUES (?)");
                ps.setString(1, categoryName);
                ps.executeUpdate();
            } else {
                PreparedStatement ps = conn.prepareStatement("UPDATE " + tableName + " SET name=? WHERE id=?");
                ps.setString(1, categoryName);
                ps.setInt(2, Integer.parseInt(id));
                ps.executeUpdate();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.setStatus(HttpServletResponse.SC_FOUND);
        response.setHeader("Location", request.getContextPath() + "/categories.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("business") == null) {
            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader("Location", request.getContextPath() + "/index.jsp?error=LoginRequired");
            return;
        }

        String action = request.getParameter("action");
        String id = request.getParameter("id");

        String business = ((String) session.getAttribute("business")).replaceAll("[^a-zA-Z]", "_").toLowerCase();
        String tableName = business + "_categories";

        if ("delete".equalsIgnoreCase(action) && id != null) {
            try (Connection conn = getConnection()) {
                PreparedStatement ps = conn.prepareStatement("DELETE FROM " + tableName + " WHERE id=?");
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        response.setStatus(HttpServletResponse.SC_FOUND);
        response.setHeader("Location", request.getContextPath() + "/categories.jsp");
    }
}
