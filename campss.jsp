<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*, java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blood Donation Camp Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            text-align: center;
        }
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
        h1 {
            color: #4A148C;
        }
        form {
            background: white;
            width: 40%;
            margin: auto;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px gray;
        }
        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
            text-align: left;
        }
        input {
            width: 95%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            background-color: #4A148C;
            color: white;
            padding: 10px;
            border: none;
            margin-top: 15px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            border-radius: 5px;
        }
        button:hover {
            background-color: #6A1B9A;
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
    <script>
        function validateForm() {
            var contact = document.getElementById("contact").value;
            var date = document.getElementById("date").value;
            var today = new Date().toISOString().split('T')[0];

            if (!/^\d{10}$/.test(contact)) {
                alert("Please enter a valid 10-digit contact number.");
                return false;
            }

            if (date < today) {
                alert("Please select a valid future date.");
                return false;
            }

            return true;
        }
    </script>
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
    <h1>Blood Donation Camp Registration Form</h1>

    <form action=" " method="post" onsubmit="return validateForm()">
        <label for="campName">Camp Name:</label>
        <input type="text" id="campName" name="campName" required>

        <label for="date">Date:</label>
        <input type="date" id="date" name="date" required>

        <label for="state">State:</label>
        <input type="text" id="state" name="state" required>

        <label for="location">Location:</label>
        <input type="text" id="location" name="location" required>

        <label for="contact">Contact (10 digits only):</label>
        <input type="text" id="contact" name="contact" pattern="\d{10}" maxlength="10" required>

        <button type="submit">Register</button>
    </form>

<%
    String campName = request.getParameter("campName");
    String date = request.getParameter("date");
    String state = request.getParameter("state");
    String location = request.getParameter("location");
    String contact = request.getParameter("contact");

    if (campName != null && date != null && state != null && location != null && contact != null) {
        if (!contact.matches("\\d{10}")) {
%>
            <script>alert("Invalid contact number. Please enter a 10-digit number."); window.location.href="camp.jsp";</script>
<%
        } else {
            Connection conn = null;
            PreparedStatement stmt = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");

                String sql = "INSERT INTO camp_organisations (camp_name, date, state, location, contact) VALUES (?, ?, ?, ?, ?)";
                stmt = conn.prepareStatement(sql);
                stmt.setString(1, campName);
                stmt.setString(2, date);
                stmt.setString(3, state);
                stmt.setString(4, location);
                stmt.setString(5, contact);

                int rowsInserted = stmt.executeUpdate();
                if (rowsInserted > 0) {
%>
                    <script>alert("Registration Successful!"); window.location.href="home.jsp";</script>
<%
                } else {
%>
                    <script>alert("Registration Failed. Please try again."); window.location.href="camp.jsp";</script>
<%
                }
            } catch (Exception e) {
%>
                <script>alert("Error: <%= e.getMessage() %>");</script>
<%
            } finally {
                if (stmt != null) try { stmt.close(); } catch (SQLException ignored) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignored) {}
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
