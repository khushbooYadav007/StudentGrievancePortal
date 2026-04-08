package srv;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateBullyingStatusServlet1")
public class UpdateBullyingStatusServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/grievance_portal";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "lock";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ 1. SESSION CHECK (SECURITY)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin.jsp");
            return;
        }

        // ✅ 2. GET PARAMETERS
        String idStr = request.getParameter("id");
        String status = request.getParameter("status");

        // ✅ 3. VALIDATION (VERY IMPORTANT)
        if (idStr == null || status == null || idStr.trim().isEmpty()) {
            response.sendRedirect("ViewBullying.jsp?msg=invalid");
            return;
        }

        int id = Integer.parseInt(idStr);

        // Allow only valid transitions
        if (!status.equals("In Process") && !status.equals("Resolved")) {
            response.sendRedirect("ViewBullying.jsp?msg=invalid");
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // ✅ 4. LOAD DRIVER
            Class.forName("com.mysql.cj.jdbc.Driver");

            // ✅ 5. CONNECT DB
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // ✅ 6. UPDATE STATUS
            String sql = "UPDATE bullying_complaint SET status=? WHERE id=?";
            ps = conn.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();

            // ✅ 7. DEBUG LOG (GOOD PRACTICE)
            System.out.println("Bullying complaint updated: " + rows);

            // ✅ 8. REDIRECT WITH SUCCESS MESSAGE
            response.sendRedirect("ViewBullying.jsp?msg=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewBullying.jsp?msg=error");
        } finally {
            // ✅ 9. CLOSE RESOURCES (VERY IMPORTANT)
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}