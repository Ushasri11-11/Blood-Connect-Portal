<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Camp Information Search</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        /* Navbar Styling */
        .navbar {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 25px 30px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.4);
        }

        .navbar img.logo {
            height: 90px;
            border-radius: 5px;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 30px;
            flex: 1;
            justify-content: center;
            margin: 0;
            padding: 0;
        }

        .nav-links li a {
            color: white;
            font-weight: bold;
            text-decoration: none;
            font-size: 17px;
            transition: color 0.3s;
        }

        .nav-links li a:hover {
            color: #ff4f5a;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 12px;
            background-color: rgba(255, 255, 255, 0.1);
            padding: 8px 15px;
            border-radius: 25px;
            color: white;
            font-weight: bold;
        }

        .user-info img {
            height: 40px;
            width: 40px;
            border-radius: 50%;
        }

        .container {
            width: 60%;
            margin: 20px auto;
            background-color: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            
            
        }

        .form-group {
            margin: 12px 0;
        }

        label {
            font-weight: bold;
        }

        input,
        select {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="submit"] {
            background-color: blueviolet;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            width: 100%;
            font-size: 16px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
        }

        th {
            background-color: #f2f2f2;
        }

        .footer {
            background-color: #1b1b1b;
            color: white;
            padding: 30px 0;
            text-align: center;
            margin-top: 50px;
            width: 100%;
        }

        .footer .social-icons-container {
            display: flex;
            justify-content: center;
            margin-bottom: 10px;
        }

        .footer .social-icons {
            display: flex;
            gap: 15px;
        }

        .footer .footer-content {
            margin-top: 10px;
        }

        .footer .footer-links {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 10px;
        }

        .footer .footer-links a {
            text-decoration: none;
            color: white;
            font-size: 14px;
        }

        .footer p {
            font-size: 14px;
            margin: 5px 0;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <img src="images/finallogo.jpeg" alt="Logo" class="logo" />

    <ul class="nav-links">
        <li><a href="home.jsp">Home</a></li>
        <li><a href="home.jsp">About</a></li>
        <li><a href="campsnavsearch.jsp">Camps</a></li>
        <li><a href="BBinformation.html">Blood Banks</a></li>
        <li><a href="contact.html">Contact</a></li>
    </ul>

    <div class="user-info">
        Hello, Ushasri Gude!
        <img src="images/profile.png" alt="User Avatar" />
    </div>
</nav>

<div class="container">
    <h2>SEARCH CAMPS</h2>
    <form method="post">
        <div class="form-group">
            <label>Date:</label>
            <input type="date" name="camp_date" required />
        </div>

        <div class="form-group">
            <label>State:</label>
            <select name="state">
                <option value="">Select State</option>
                <option value="Telangana">Telangana</option>
                <option value="Andhra Pradesh">Andhra Pradesh</option>
                <option value="Karnataka">Karnataka</option>
                <option value="Maharashtra">Maharashtra</option>
                <option value="Delhi">Delhi</option>
                <option value="Tamil Nadu">Tamil Nadu</option>
                <option value="West Bengal">West Bengal</option>
            </select>
        </div>

        <input type="submit" name="search" value="Search" />
    </form>

    <div style="margin-top: 20px;">
        <%
            if (request.getParameter("search") != null) {
                String date = request.getParameter("camp_date");
                String state = request.getParameter("state");

                Connection con = null;
                PreparedStatement pst = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");

                    StringBuilder query = new StringBuilder("SELECT camp_name, location, contact FROM camp_organisations WHERE date = ?");
                    if (state != null && !state.isEmpty()) {
                        query.append(" AND state = ?");
                    }

                    pst = con.prepareStatement(query.toString());
                    int index = 1;
                    pst.setString(index++, date);
                    if (state != null && !state.isEmpty()) {
                        pst.setString(index++, state);
                    }

                    rs = pst.executeQuery();

                    out.println("<h3>Camp Results</h3>");
                    out.println("<table>");
                    out.println("<tr><th>Camp Name</th><th>Location</th><th>Contact</th></tr>");

                    boolean found = false;
                    while (rs.next()) {
                        found = true;
                        out.println("<tr>");
                        out.println("<td>" + rs.getString("camp_name") + "</td>");
                        out.println("<td>" + rs.getString("location") + "</td>");
                        out.println("<td>" + rs.getString("contact") + "</td>");
                        out.println("</tr>");
                    }

                    if (!found) {
                        out.println("<tr><td colspan='3'>No camps found for the selected filters.</td></tr>");
                    }

                    out.println("</table>");

                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) {}
                    if (pst != null) try { pst.close(); } catch (SQLException e) {}
                    if (con != null) try { con.close(); } catch (SQLException e) {}
                }
            }
        %>
    </div>
</div>

<footer class="footer">
    <div class="social-icons-container">
        <div class="social-icons">
            <a href="https://facebook.com"><img src="images/ff.jpeg" alt="Facebook" width="30px" height="30px" /></a>
            <a href="https://instagram.com"><img src="images/insta.jpeg" alt="Instagram" width="30px" height="30px" /></a>
            <a href="https://youtube.com"><img src="images/youtube.jpeg" alt="YouTube" width="30px" height="30px" /></a>
            <a href="https://twitter.com"><img src="images/twitter.jpeg" alt="Twitter" width="30px" height="30px" /></a>
            <a href="https://linkedin.com"><img src="images/linked.jpeg" alt="LinkedIn" width="30px" height="30px" /></a>
        </div>
    </div>
    <div class="footer-content">
        <div class="footer-links">
            <a href="#legal">Legal Stuff</a>
            <a href="#privacy">Privacy Policy</a>
            <a href="#security">Security</a>
            <a href="#accessibility">Website Accessibility</a>
            <a href="#cookies">Manage Cookies</a>
        </div>
        <p>&copy; 2024 Blood Connect Portal</p>
    </div>
</footer>
</body>
</html>
