package srv;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateCampusStatusServlet1")
public class UpdateCampusStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String status = request.getParameter("status");

        if (id == null || status == null) {
            response.sendRedirect("error.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/grievance_portal",
                "root",
                "lock"
            );

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE campus_complaints SET status=? WHERE id=?"
            );

            ps.setString(1, status);
            ps.setInt(2, Integer.parseInt(id));

            ps.executeUpdate();

            conn.close();

            response.sendRedirect("ViewCampusComplaint.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}