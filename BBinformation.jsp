<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Bank Registration</title>
</head>
<body>
<%
    // Database connection parameters
    String dbURL = "jdbc:mysql://localhost:3306/bloodbank";
    String dbUser = "root";
    String dbPass = "";

    // Form parameters
    String bloodBankName = request.getParameter("blood_bank_name");
    String parentHospitalName = request.getParameter("parent_hospital_name");
    String shortName = request.getParameter("short_name");
    String category = request.getParameter("category");
    String contactPerson = request.getParameter("contact_person");
    String email = request.getParameter("email");
    String contactNo = request.getParameter("contact_no");
    String licenseNo = request.getParameter("license_no");
    String componentFacility = request.getParameter("component_facility");
    String apheresisFacility = request.getParameter("apheresis_facility");
    String helplineNo = request.getParameter("helpline_no");
    String state = request.getParameter("state");
    String district = request.getParameter("district");
    String city = request.getParameter("city");
    String latitudeStr = request.getParameter("latitude");
    String longitudeStr = request.getParameter("longitude");

    Connection conn = null;
    PreparedStatement pstmt = null;
    Double latitude = null;
    Double longitude = null;

    try {
        // Load MySQL JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        // Establish connection
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        // Validate latitude and longitude
        if (latitudeStr != null && !latitudeStr.trim().isEmpty()) {
            latitude = Double.parseDouble(latitudeStr);
            if (latitude < -90.0 || latitude > 90.0) {
                out.println("<h3>Error: Latitude must be between -90 and 90 degrees.</h3>");
                return;
            }
        }
        if (longitudeStr != null && !longitudeStr.trim().isEmpty()) {
            longitude = Double.parseDouble(longitudeStr);
            if (longitude < -180.0 || longitude > 180.0) {
                out.println("<h3>Error: Longitude must be between -180 and 180 degrees.</h3>");
                return;
            }
        }

        // SQL query
        String sql = "INSERT INTO blood_bank (blood_bank_name, parent_hospital_name, short_name, category, " +
                    "contact_person, email, contact_no, license_no, component_facility, apheresis_facility, " +
                    "helpline_no, state, district, city, latitude, longitude) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        // Prepare statement
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, bloodBankName);
        pstmt.setString(2, parentHospitalName);
        pstmt.setString(3, shortName);
        pstmt.setString(4, category);
        pstmt.setString(5, contactPerson);
        pstmt.setString(6, email);
        pstmt.setString(7, contactNo);
        pstmt.setString(8, licenseNo);
        pstmt.setString(9, componentFacility);
        pstmt.setString(10, apheresisFacility);
        pstmt.setString(11, helplineNo);
        pstmt.setString(12, state);
        pstmt.setString(13, district);
        pstmt.setString(14, city);
        pstmt.setObject(15, latitude);
        pstmt.setObject(16, longitude);

        // Execute the query
        int rowsAffected = pstmt.executeUpdate();

        if (rowsAffected > 0) {
            out.println("<h3>Registration successful!</h3>");
        } else {
            out.println("<h3>Registration failed!</h3>");
        }

    } catch (NumberFormatException e) {
        out.println("<h3>Error: Latitude or longitude must be a valid number.</h3>");
    } catch (Exception e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
        e.printStackTrace();
    } finally {
        // Close resources
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
%>
</body>
</html>