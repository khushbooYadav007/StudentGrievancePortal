package srv;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateFacultyStatusServlet1")
public class UpdateFacultyStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String complaintId = request.getParameter("id");
        String newStatus = request.getParameter("status");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/grievance_portal",
                "root",
                "lock"
            );

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE grievances_facultyAcademics SET status=? WHERE complaint_id=?"
            );

            ps.setString(1, newStatus);
            ps.setString(2, complaintId);

            ps.executeUpdate();

            conn.close();

            // 🔥 redirect back (refresh data)
            response.sendRedirect("ViewFaculty.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}