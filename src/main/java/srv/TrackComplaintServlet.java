package srv;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/TrackComplaintServlet1")
public class TrackComplaintServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    private static final String URL = "jdbc:mysql://localhost:3306/grievance_portal";
    private static final String USER = "root";
    private static final String PASS = "lock";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("complaint_id");
        String key = request.getParameter("secret_key");

        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASS);

            // 🔍 1. FACULTY TABLE
            PreparedStatement ps1 = conn.prepareStatement(
                "SELECT * FROM grievances_facultyAcademics WHERE complaint_id=? AND secret_key=?");
            ps1.setString(1, id);
            ps1.setString(2, key);
            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                request.setAttribute("status", rs1.getString("status"));
                request.setAttribute("category", rs1.getString("category"));
                request.setAttribute("description", rs1.getString("description"));
                request.setAttribute("date", rs1.getTimestamp("created_at"));
                request.setAttribute("type", "Faculty");

                request.getRequestDispatcher("TrackComplaint.jsp").forward(request, response);
                return;
            }

            // 🔍 2. CAMPUS TABLE
            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT * FROM campus_complaints WHERE id=? AND secret_key=?");
            ps2.setString(1, id);
            ps2.setString(2, key);
            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
                request.setAttribute("status", rs2.getString("status"));
                request.setAttribute("category", rs2.getString("category"));
                request.setAttribute("description", rs2.getString("description"));
                request.setAttribute("date", rs2.getTimestamp("submitted_at"));
                request.setAttribute("type", "Campus");

                request.getRequestDispatcher("TrackComplaint.jsp").forward(request, response);
                return;
            }

            // 🔍 3. BULLYING TABLE
            PreparedStatement ps3 = conn.prepareStatement(
                "SELECT * FROM bullying_complaint WHERE id=? AND secret_key=?");
            ps3.setString(1, id);
            ps3.setString(2, key);
            ResultSet rs3 = ps3.executeQuery();

            if (rs3.next()) {
                request.setAttribute("status", rs3.getString("status"));
                request.setAttribute("category", rs3.getString("bullying_category"));
                request.setAttribute("description", rs3.getString("description"));
                request.setAttribute("date", rs3.getTimestamp("submitted_at"));
                request.setAttribute("type", "Bullying");

                request.getRequestDispatcher("TrackComplaint.jsp").forward(request, response);
                return;
            }

            // ❌ NOT FOUND
            request.setAttribute("error", "Invalid Complaint ID or Secret Key");
            request.getRequestDispatcher("TrackComplaint.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server Error");
            request.getRequestDispatcher("TrackComplaint.jsp").forward(request, response);
        }
    }
}