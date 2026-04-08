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

@WebServlet("/BullyingServlet1")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 5 * 1024 * 1024,   // 5MB
    maxRequestSize = 10 * 1024 * 1024 // 10MB
)
public class BullyingServlet extends HttpServlet {
	 
	private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "uploads"; // folder inside your project

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String identityType = request.getParameter("identityType");
        String studentName = request.getParameter("studentName");
        String rollNo = request.getParameter("rollNo");
        String studentClass = request.getParameter("studentClass");
        String bullyingCategory = request.getParameter("bullyingCategory");
        String incidentDate = request.getParameter("incidentDate");
        String location = request.getParameter("location");
        String perpetrator = request.getParameter("perpetrator");
        String description = request.getParameter("description");
        String secretKey = request.getParameter("secretKey");

        // File handling
        Part filePart = request.getPart("evidence");
        String fileName = null;
        if(filePart != null && filePart.getSize() > 0){
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            fileName = new File(filePart.getSubmittedFileName()).getName();
            filePart.write(uploadPath + File.separator + fileName);
        }

        // Database connection
        String jdbcURL = "jdbc:mysql://localhost:3306/grievance_portal";
        String dbUser = "root"; // your DB username
        String dbPass = "lock";     // your DB password

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

            String sql = "INSERT INTO bullying_complaint " +
                    "(identity_type, student_name, roll_no, student_class, bullying_category, incident_date, location, perpetrator, description, evidence, secret_key) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, identityType);
            stmt.setString(2, studentName);
            stmt.setString(3, rollNo);
            stmt.setString(4, studentClass);
            stmt.setString(5, bullyingCategory);
            stmt.setString(6, incidentDate);
            stmt.setString(7, location);
            stmt.setString(8, perpetrator);  // optional
            stmt.setString(9, description);
            stmt.setString(10, fileName);    // optional
            stmt.setString(11, secretKey);

            int row = stmt.executeUpdate();
            conn.close();

            if(row > 0){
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
            	"box-shadow:0 8px 20px rgba(0,0,0,0.1);text-align:center;width:400px;" +
            	"}" +

            	".success-icon{" +
            	"font-size:50px;color:#28a745;margin-bottom:10px;" +
            	"}" +

            	".key-box{" +
            	"background:#eef4ff;border:2px dashed #4A90E2;" +
            	"padding:12px;margin:15px 0;font-size:20px;font-weight:bold;border-radius:8px;" +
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

            	"<button onclick=\"window.location.href='index.jsp'\">Go to Home</button>" +
            	"</div>" +

            	"</body>" +
            	"</html>"
            	);
            } else {
                response.getWriter().println("<h3>Error submitting complaint. Try again!</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Server Error: " + e.getMessage() + "</h3>");
        }
    }
}