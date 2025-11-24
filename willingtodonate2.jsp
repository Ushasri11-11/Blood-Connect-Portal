<html>
<head>
<style>.navbar {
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
<%@page import="java.sql.*"%>
<%
    // Get form data
    String bloodType = request.getParameter("bloodType");
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String birthDate = request.getParameter("birthDate");
    String gender = request.getParameter("gender");
    String occupation = request.getParameter("occupation");
    String phoneNumber = request.getParameter("phoneNumber");
    String email = request.getParameter("email");
    String streetAddress = request.getParameter("streetAddress");
    String city = request.getParameter("city");
    String stateProvince = request.getParameter("stateProvince");
    String postalCode = request.getParameter("postalCode");
    String weight = request.getParameter("weight");
    String pulse = request.getParameter("pulse");
    String hb = request.getParameter("hb");
    String bp = request.getParameter("bp");
    String temperature = request.getParameter("temperature");
    String lastDonationDate = request.getParameter("lastDonationDate");
    String donatedPreviously = request.getParameter("donatedPreviously");

    // Database connection and insertion
    Connection con = null;
    PreparedStatement pst = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");

        String query = "INSERT INTO donors (bloodType, firstName, lastName, birthDate, gender, occupation, phoneNumber, email, streetAddress, city, stateProvince, postalCode, weight, pulse, hb, bp, temperature, lastDonationDate, donatedPreviously) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        pst = con.prepareStatement(query);
        pst.setString(1, bloodType);
        pst.setString(2, firstName);
        pst.setString(3, lastName);
        pst.setString(4, birthDate);
        pst.setString(5, gender);
        pst.setString(6, occupation);
        pst.setString(7, phoneNumber);
        pst.setString(8, email);
        pst.setString(9, streetAddress);
        pst.setString(10, city);
        pst.setString(11, stateProvince);
        pst.setString(12, postalCode);
        pst.setString(13, weight);
        pst.setString(14, pulse);
        pst.setString(15, hb);
        pst.setString(16, bp);
        pst.setString(17, temperature);
        pst.setString(18, lastDonationDate);
        pst.setString(19, donatedPreviously);

        int rows = pst.executeUpdate();

        if (rows > 0) {
            // Display success message and main details in a table
            out.println("<h2>Data stored successfully!</h2>");
            out.println("<h3>Patient Details:</h3>");
            out.println("<table border='1' cellpadding='10'>");
            out.println("<tr><th>Field</th><th>Value</th></tr>");
            out.println("<tr><td>Name</td><td>" + firstName + " " + lastName + "</td></tr>");
            out.println("<tr><td>Blood Type</td><td>" + bloodType + "</td></tr>");
            out.println("<tr><td>Phone Number</td><td>" + phoneNumber + "</td></tr>");
            out.println("<tr><td>Email</td><td>" + email + "</td></tr>");
            out.println("<tr><td>Address</td><td>" + streetAddress + ", " + city + ", " + stateProvince + ", " + postalCode + "</td></tr>");
            out.println("<tr><td>Weight</td><td>" + weight + " kg</td></tr>");
            out.println("<tr><td>Last Donation Date</td><td>" + lastDonationDate + "</td></tr>");
            out.println("</table>");
        } else {
            out.println("<h2>Error: No rows were inserted.</h2>");
        }
    } catch (ClassNotFoundException e) {
        out.println("<h2>Error loading JDBC driver: " + e.getMessage() + "</h2>");
    } catch (SQLException e) {
        out.println("<h2>SQL error: " + e.getMessage() + "</h2>");
    } finally {
        // Close resources
        if (pst != null) {
            try {
                pst.close();
            } catch (SQLException e) {
                out.println("<h2>Error closing PreparedStatement: " + e.getMessage() + "</h2>");
            }
        }
        if (con != null) {
            try {
                con.close();
            } catch (SQLException e) {
                out.println("<h2>Error closing Connection: " + e.getMessage() + "</h2>");
            }
        }
    }
%>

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