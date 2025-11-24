<%@ page import="java.sql.*" %>
<%@ page session="true" contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Donor Profile</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 50px;
            background-color: #f9f9f9;
        }
        table {
            border-collapse: collapse;
            width: 60%;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #444;
        }
        th, td {
            padding: 10px;
            text-align: left;
        }
        h2, h3 {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<%
    // Get session attributes
    String username = (String) session.getAttribute("username");
    String emailParam = (String) session.getAttribute("email");

    // Redirect to login if no session data
    if (username == null && emailParam == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Database connection details
    String url = "jdbc:mysql://localhost:3306/bloodbank";
    String dbUser = "root";
    String dbPass = "";

    String firstName = "", lastName = "", bloodType = "", phoneNumber = "", email = "";
    String streetAddress = "", city = "", stateProvince = "", postalCode = "";
    String weight = "", lastDonationDate = "";
    int donationCount = 0, requestCount = 0;

    try {
        // Load JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, dbUser, dbPass);

        // Process username to remove spaces and convert to lowercase
        String usernameKey = username != null ? username.replaceAll("\\s+", "").toLowerCase() : "";
        out.println("<p style='color:blue;'>Username for matching: " + usernameKey + "</p>");

        // Fetch donor details from donors table
        String donorQuery = "SELECT * FROM donors WHERE LOWER(REPLACE(CONCAT(firstName, lastName), ' ', '')) = ?";
        PreparedStatement donorPst = con.prepareStatement(donorQuery);
        donorPst.setString(1, usernameKey);
        ResultSet donorRs = donorPst.executeQuery();
        if (donorRs.next()) {
            firstName = donorRs.getString("firstName");
            lastName = donorRs.getString("lastName");
            bloodType = donorRs.getString("bloodType");
            phoneNumber = donorRs.getString("phoneNumber");
            email = donorRs.getString("email");
            streetAddress = donorRs.getString("streetAddress");
            city = donorRs.getString("city");
            stateProvince = donorRs.getString("stateProvince");
            postalCode = donorRs.getString("postalcode");
            weight = donorRs.getString("weight");
            lastDonationDate = donorRs.getString("lastDonationDate");
        } else {
            out.println("<p style='color:red;'>No donor data found for this user in donors table.</p>");
        }
        donorRs.close();
        donorPst.close();

        // Count donations from donorstracking table
        String countQuery = "SELECT COUNT(*) FROM donorstracking WHERE LOWER(REPLACE(donor_name, ' ', '')) = ?";
        PreparedStatement countPst = con.prepareStatement(countQuery);
        countPst.setString(1, usernameKey);
        ResultSet countRs = countPst.executeQuery();
        if (countRs.next()) {
            donationCount = countRs.getInt(1);
        }
        countRs.close();
        countPst.close();

        // Fetch email from freshuser if not found in donors
        if (email == null || email.isEmpty()) {
            String emailQuery = "SELECT email FROM freshuser WHERE LOWER(REPLACE(Namee, ' ', '')) = ?";
            PreparedStatement emailPst = con.prepareStatement(emailQuery);
            emailPst.setString(1, usernameKey);
            ResultSet emailRs = emailPst.executeQuery();
            if (emailRs.next()) {
                email = emailRs.getString("email");
            }
            emailRs.close();
            emailPst.close();
        }
        out.println("<p style='color:blue;'>Email for blood request matching: " + (email != null ? email : "Not found") + "</p>");

        // Count blood requests from requestform table
        if (email != null && !email.isEmpty()) {
            String requestQuery = "SELECT COUNT(*) FROM requestform WHERE email = ?";
            PreparedStatement requestPst = con.prepareStatement(requestQuery);
            requestPst.setString(1, email);
            ResultSet requestRs = requestPst.executeQuery();
            if (requestRs.next()) {
                requestCount = requestRs.getInt(1);
            }
            requestRs.close();
            requestPst.close();
        }

        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

<h2>Welcome, <%= firstName %> <%= lastName %>!</h2>

<table>
    <tr><th>Field</th><th>Filled</th></tr>
    <tr><td>Blood Type</td><td><%= bloodType != null ? bloodType : "N/A" %></td></tr>
    <tr><td>Phone Number</td><td><%= phoneNumber != null ? phoneNumber : "N/A" %></td></tr>
    <tr><td>Email</td><td><%= email != null ? email : "N/A" %></td></tr>
    <tr><td>Address</td><td><%= (streetAddress != null ? streetAddress : "") + ", " + (city != null ? city : "") + ", " + (stateProvince != null ? stateProvince : "") + ", " + (postalCode != null ? postalCode : "") %></td></tr>
    <tr><td>Weight</td><td><%= weight != null ? weight + " kg" : "N/A" %></td></tr>
    <tr><td>Last Donation Date</td><td><%= lastDonationDate != null ? lastDonationDate : "N/A" %></td></tr>
</table>

<h3>No. of Donations: <%= donationCount %></h3>
<h3>No. of Blood Requests: <%= requestCount %></h3>

</body>
</html>