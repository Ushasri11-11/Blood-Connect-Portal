<%@ page import="java.sql.*" %>
<%
    String email = request.getParameter("email");
    String report = request.getParameter("report");

    if (email != null && report != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");
            PreparedStatement pst = con.prepareStatement("INSERT INTO contactdata (email, report) VALUES (?, ?)");

            pst.setString(1, email);
            pst.setString(2, report);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                out.println("<script>alert('Report submitted successfully!'); window.location='home.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to submit report!'); window.location='contact.html';</script>");
            }

            pst.close();
            con.close();
        } catch (Exception e) {
            out.println("<script>alert('Error: " + e.getMessage() + "'); window.location='contact.html';</script>");
            e.printStackTrace();
        }
    } else {
        out.println("<script>alert('Please fill all fields!'); window.location='contact.html';</script>");
    }
%>
