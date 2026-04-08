package srv;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/CampusServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class CampusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // ✅ 1. GET DATA
        String category = request.getParameter("category");
        String otherCategory = request.getParameter("otherCategory");
        String location = request.getParameter("location");
        String studentClass = request.getParameter("studentClass");
        String roomNumber = request.getParameter("roomNumber");
        String priority = request.getParameter("priority");
        String description = request.getParameter("description");

        // ✅ Generate Secret Key (IMPORTANT FIX)
        String secretKey = java.util.UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        // Handle "Other"
        if ("Other".equals(category) && otherCategory != null && !otherCategory.trim().isEmpty()) {
            category = otherCategory;
        }

        // ✅ 2. VALIDATION
        if (category == null || category.trim().isEmpty()) {
            response.getWriter().println("<h3>Category is required!</h3>");
            return;
        }

        if (location == null || location.trim().isEmpty()) {
            response.getWriter().println("<h3>Location is required!</h3>");
            return;
        }

        if (description == null || description.trim().isEmpty()) {
            response.getWriter().println("<h3>Description is required!</h3>");
            return;
        }

        // ✅ 3. FILE UPLOAD
        String fileName = null;

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        try {
            Part part = request.getPart("evidence");

            if (part != null && part.getSize() > 0) {
                String originalName = part.getSubmittedFileName();
                fileName = System.currentTimeMillis() + "_" + originalName;

                part.write(uploadPath + File.separator + fileName);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ 4. DATABASE INSERT
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/grievance_portal",
                    "root",
                    "lock"
            );

            String sql = "INSERT INTO campus_complaints " +
                    "(category, other_category, location, student_class, room_number, priority, secret_key, description, document_path) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, category);
            ps.setString(2, otherCategory);
            ps.setString(3, location);
            ps.setString(4, studentClass);
            ps.setString(5, roomNumber);
            ps.setString(6, priority);
            ps.setString(7, secretKey);
            ps.setString(8, description);
            ps.setString(9, fileName);

            int result = ps.executeUpdate();

            ps.close();
            con.close();

            // ✅ 5. SUCCESS RESPONSE (CLEAN UI)
            if (result > 0) {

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
                "<p>Your campus complaint has been recorded successfully.</p>" +

                "<p><b>Save this Secret Key to track your complaint:</b></p>" +

                "<div class='key-box'>" + secretKey + "</div>" +

                "<p style='font-size:13px;color:gray;'>Do not share this key with anyone.</p>" +

                "<button onclick=\"window.location.href='campus1.jsp'\">Back to Form</button>" +
                "</div>" +

                "</body>" +
                "</html>"
                );

            } else {
                response.getWriter().println("<h3>Failed to submit complaint. Try again!</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.getWriter().println(
                "<h3 style='color:red;'>Something went wrong. Please try again later.</h3>"
            );
        }
    }
}