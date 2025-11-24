<%@page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blood Donor Tracking System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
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
        header {
            background-color: blueviolet;
            color: white;
            text-align: center;
            padding: 20px;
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
        select, input {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            background-color: blueviolet;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            width: 100%;
            font-size: 16px;
            cursor: pointer;
        }
        button:hover {
            background-color: darkviolet;
        }
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 10px;
            text-align: center;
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
        const districtData = {
            "AP": ["Guntur", "Krishna", "Visakhapatnam", "Chittoor", "Kadapa", "Nellore", "Prakasam"]
        };

        const cityData = {
            "Guntur": ["Guntur", "Tenali", "Mangalagiri"],
            "Krishna": ["Vijayawada", "Machilipatnam", "Gannavaram"],
            "Visakhapatnam": ["Visakhapatnam", "Anakapalle", "Bheemunipatnam"],
            "Chittoor": ["Tirupati", "Madanapalle", "Chittoor"],
            "Kadapa": ["Kadapa", "Proddatur", "Rayachoti"],
            "Nellore": ["Nellore", "Gudur", "Kavali"],
            "Prakasam": ["Ongole", "Chirala", "Markapur"]
        };

        function updateDistricts() {
            let state = document.getElementById("state").value;
            let districtSelect = document.getElementById("district");
            districtSelect.innerHTML = "<option value=''>Select District</option>";

            if (state in districtData) {
                districtData[state].forEach(district => {
                    let option = document.createElement("option");
                    option.value = district;
                    option.textContent = district;
                    districtSelect.appendChild(option);
                });
            }
            updateCities(); // Reset city dropdown
        }

        function updateCities() {
            let district = document.getElementById("district").value;
            let citySelect = document.getElementById("city");
            citySelect.innerHTML = "<option value=''>Select City</option>";

            if (district in cityData) {
                cityData[district].forEach(city => {
                    let option = document.createElement("option");
                    option.value = city;
                    option.textContent = city;
                    citySelect.appendChild(option);
                });
            }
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
    

    <div class="container">
        <h2>Find Nearby Blood Donors</h2>
        <form method="POST">
            <div class="form-group">
                <label for="state">State</label>
                <select id="state" name="state" required onchange="updateDistricts()">
                    <option value="">Select State</option>
                    <option value="AP">Andhra Pradesh</option>
                </select>
            </div>
            <div class="form-group">
                <label for="district">District</label>
                <select id="district" name="district" required onchange="updateCities()">
                    <option value="">Select District</option>
                </select>
            </div>
            <div class="form-group">
                <label for="city">City</label>
                <select id="city" name="city" required>
                    <option value="">Select City</option>
                </select>
            </div>
            <div class="form-group">
                <label for="blood_type">Blood Type</label>
                <select id="blood_type" name="blood_type" required>
                    <option value="">Select Blood Type</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                </select>
            </div>
            <button type="submit">Find Donors</button>
        </form>

        <h2>Nearby Blood Donors</h2>
        <table>
            <thead>
                <tr>
                    <th>Donor Name</th>
                    <th>Contact</th>
                </tr>
            </thead>
            <tbody>
                <%
            // Get parameters from the request
            String state = request.getParameter("state");
            String district = request.getParameter("district");
            String city = request.getParameter("city");
            String bloodType = request.getParameter("blood_type");

            Connection con = null;
            PreparedStatement pst = null;
            ResultSet rs = null;

            if (state != null && district != null && city != null && bloodType != null && 
                !state.isEmpty() && !district.isEmpty() && !city.isEmpty() && !bloodType.isEmpty()) {
                try {
                    // Load MySQL JDBC Driver
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    // Establish database connection
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");

                    // Prepare SQL statement
                    String sql = "SELECT donor_name, contact FROM donorstracking WHERE state = ? AND district = ? AND city = ? AND blood_type = ?";
                    pst = con.prepareStatement(sql);
                    pst.setString(1, state);
                    pst.setString(2, district);
                    pst.setString(3, city);
                    pst.setString(4, bloodType);

                    // Execute query
                    rs = pst.executeQuery();

                    // Check if any results are found
                    if (!rs.isBeforeFirst()) {
                        out.println("<tr><td colspan='2' class='error'>No donors found for the selected criteria.</td></tr>");
                    } else {
                        while (rs.next()) {
                            String name = rs.getString("donor_name");
                            String contact = rs.getString("contact");
                            out.println("<tr>");
                            out.println("<td>" + name + "</td>");
                            out.println("<td>" + contact + "</td>");
                            out.println("</tr>");
                        }
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='2' class='error'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    // Close resources
                    try {
                        if (rs != null) rs.close();
                        if (pst != null) pst.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        out.println("<tr><td colspan='2' class='error'>Error closing resources: " + e.getMessage() + "</td></tr>");
                    }
                }
            } else {
                out.println("<tr><td colspan='2' class='error'>Please provide all search criteria (state, district, city, blood type).</td></tr>");
            }
        %>
            </tbody>
        </table>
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