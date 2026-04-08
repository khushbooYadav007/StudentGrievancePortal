package srv;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.UUID;

@WebServlet("/FacultyComplaintServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,   // 1MB
        maxFileSize = 1024 * 1024 * 5,     // 5MB
        maxRequestSize = 1024 * 1024 * 10  // 10MB
)
public class FacultyComplaintServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        // 1. GET FORM DATA
        String identityType = request.getParameter("identityType");
        String studentName = request.getParameter("studentName");
        String rollNo = request.getParameter("rollNo");
        String studentClass = request.getParameter("studentClass");

        String category = request.getParameter("category");
        String course = request.getParameter("course");
        String facultyName = request.getParameter("facultyName");
        String secretKey = request.getParameter("secretKey");
        String description = request.getParameter("description");

        // 2. VALIDATION
        if (facultyName == null || facultyName.trim().isEmpty()) {
            response.getWriter().println("Faculty Name is required!");
            return;
        }

        if (category == null || category.trim().isEmpty()) {
            response.getWriter().println("Category is required!");
            return;
        }

        if (description == null || description.trim().isEmpty()) {
            response.getWriter().println("Description is required!");
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // 3. DB CONNECTION
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/grievance_portal",
                    "root",
                    "lock" // 🔴 change this
            );

            // 4. FILE UPLOAD (OPTIONAL)
            Part filePart = request.getPart("evidence");
            String fileName = null;

            if (filePart != null && filePart.getSize() > 0) {
                fileName = filePart.getSubmittedFileName();

                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdir();

                filePart.write(uploadPath + File.separator + fileName);
            }

            // 5. INSERT INTO DB
            String sql = "INSERT INTO grievances_facultyAcademics "
                    + "(complaint_id, identity_type, student_name, roll_no, class, "
                    + "category, course, faculty_name, description, evidence_path, secret_key) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            ps = conn.prepareStatement(sql);

            String complaintId = UUID.randomUUID().toString();

            ps.setString(1, complaintId);
            ps.setString(2, identityType);
            ps.setString(3, studentName);
            ps.setString(4, rollNo);
            ps.setString(5, studentClass);
            ps.setString(6, category);
            ps.setString(7, course);
            ps.setString(8, facultyName);
            ps.setString(9, description);
            ps.setString(10, fileName); // can be null
            ps.setString(11, secretKey);

            int result = ps.executeUpdate();

            // 6. RESPONSE
            if (result > 0) {

                response.setContentType("text/html");

                response.getWriter().println(
                "<!DOCTYPE html>" +
                "<html>" +
                "<head>" +
                "<meta charset='UTF-8'>" +
                "<title>Success</title>" +

                "<style>" +
                "body{font-family:Arial;background:#f4f6fb;display:flex;justify-content:center;align-items:center;height:100vh;margin:0;}" +

                ".card{" +
                "background:white;padding:30px 40px;border-radius:12px;" +
                "box-shadow:0 8px 20px rgba(0,0,0,0.1);text-align:center;width:420px;" +
                "}" +

                ".success-icon{" +
                "font-size:50px;color:#28a745;margin-bottom:10px;" +
                "}" +

                ".key-box{" +
                "background:#eef4ff;border:2px dashed #4A90E2;" +
                "padding:12px;margin:15px 0;font-size:20px;font-weight:bold;border-radius:8px;" +
                "letter-spacing:2px;" +
                "}" +

                "button{" +
                "margin-top:15px;padding:10px 15px;border:none;" +
                "background:#4A90E2;color:white;border-radius:6px;cursor:pointer;" +
                "}" +

                "button:hover{background:#357bd8;}" +

                "</style>" +
                "</head>" +

                "<body>" +

                "<div class='card'>" +
                "<div class='success-icon'>✔</div>" +

                "<h2>Complaint Submitted</h2>" +
                "<p>Your complaint has been recorded successfully.</p>" +

                "<p><b>Save this Secret Key to track your complaint:</b></p>" +

                "<div class='key-box'>" + secretKey + "</div>" +

                "<p style='font-size:13px;color:gray;'>Do not share this key with anyone.</p>" +

                "<button onclick=\"window.location.href='FacultyAcademics.jsp'\">Back to Form</button>" +
                "</div>" +

                "</body>" +
                "</html>"
                );
            }else {
                response.getWriter().println("Failed to submit complaint.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}