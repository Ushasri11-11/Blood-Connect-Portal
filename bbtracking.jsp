<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="javax.servlet.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blood Bank Tracking System</title>
    <style>
      .footer {
        background-color: #1b1b1b;
        color: white;
        padding: 30px 0;
        text-align: center;
        margin-top: 50px;
        width: 100%;
      }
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
        box-shadow: 0 4px 8px white(0, 0, 0, 0.1);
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
      select,
      textarea {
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
      .footer {
        background-color: #1b1b1b;
        color: white;
        padding: 30px 0;
        text-align: center;
        margin-top: 50px;
        width: 100%;
        /* Removed position: fixed and bottom: 0 */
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
        margin-top: 10px; /* Adds space between icons and text */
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

    <div class="container">
        <h2>Find Nearby Blood Banks</h2>
        <form action ="" method="POST">
            <div class="form-group">
                <label for="state">State</label>
                <select id="state" name="state" required>
                    <option value="">Select State</option>
                    <option value="Andhra Pradesh">Andhra Pradesh</option>
                </select>
            </div>
            <div class="form-group">
                <label for="district">District</label>
                <select id="district" name="district" required>
                    <option value="">Select District</option>
                
                    <option value="Anantapur">Anantapur</option>
            <option value="Chittoor">Chittoor</option>
            <option value="East Godavari">East Godavari</option>
            <option value="Guntur">Guntur</option>
            <option value="Krishna">Krishna</option>
            <option value="Kurnool">Kurnool</option>
            <option value="Prakasam">Prakasam</option>
            <option value="Nellore">Nellore</option>
            <option value="Srikakulam">Srikakulam</option>
            <option value="Visakhapatnam">Visakhapatnam</option>
            <option value="Vizianagaram">Vizianagaram</option>
            <option value="West Godavari">West Godavari</option>
            <option value="Kadapa">Kadapa</option>
            <option value="Parvathipuram Manyam">Parvathipuram Manyam</option>
            <option value="Annamayya">Annamayya</option>
            <option value="Tirupati">Tirupati</option>
            <option value="Nandyal">Nandyal</option>
            <option value="Sri Sathya Sai">Sri Sathya Sai</option>
            <option value="Kakinada">Kakinada</option>
            <option value="NTR">NTR</option>
            <option value="Eluru">Eluru</option>
            <option value="Palnadu">Palnadu</option>
            <option value="Bapatla">Bapatla</option>
            <option value="Sri Potti Sriramulu Nellore">
              Sri Potti Sriramulu Nellore
            </option>
                </select>
            </div>
            <div class="form-group">
                <label for="city">City</label>
                <select id="city" name="city" required>
                    <option value="">Select City</option>
                    <option value="Vijayawada">Vijayawada</option>
            <option value="Visakhapatnam">Visakhapatnam</option>
            <option value="Guntur">Guntur</option>
            <option value="Nellore">Nellore</option>
            <option value="Kurnool">Kurnool</option>
            <option value="Tirupati">Tirupati</option>
            <option value="Rajahmundry">Rajahmundry</option>
            <option value="Kakinada">Kakinada</option>
            <option value="Anantapur">Anantapur</option>
            <option value="Ongole">Ongole</option>
            <option value="Kadapa">Kadapa</option>
            <option value="Eluru">Eluru</option>
            <option value="Chittoor">Chittoor</option>
            <option value="Machilipatnam">Machilipatnam</option>
            <option value="Proddatur">Proddatur</option>
            <option value="Srikakulam">Srikakulam</option>
            <option value="Vizianagaram">Vizianagaram</option>
            <option value="Nandyal">Nandyal</option>
            <option value="Tenali">Tenali</option>
            <option value="Bhimanapalli">Bhimanapalli</option>
            <option value="Adoni">Adoni</option>
            <option value="Narasaraopet">Narasaraopet</option>
                </select>
            </div>
            <button type="submit">Find Blood Banks</button>
        </form>

        <div id="results">
            <%
                String state = request.getParameter("state");
                String district = request.getParameter("district");
                String city = request.getParameter("city");

                if (state != null && !state.isEmpty() && district != null && !district.isEmpty() && city != null && !city.isEmpty()) {
                    Connection conn = null;
                    PreparedStatement pstmt = null;
                    ResultSet rs = null;

                    try {
                        // Load MySQL Driver
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        // Connect to Database
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank?useSSL=false&allowPublicKeyRetrieval=true", "root", "");

                        // Prepare Query
                        String query = "SELECT Bloodbanknamee, address, contact FROM bloodbanktracking WHERE state=? AND district=? AND city=?";
                        pstmt = conn.prepareStatement(query);
                        pstmt.setString(1, state);
                        pstmt.setString(2, district);
                        pstmt.setString(3, city);

                        // Execute Query
                        rs = pstmt.executeQuery();

                        out.println("<h2>Available Blood Banks</h2>");
                        if (!rs.isBeforeFirst()) {
                            out.println("<p>No blood banks found for the selected location.</p>");
                        } else {
                            out.println("<ul>");
                            while (rs.next()) {
                                out.println("<li><strong>" + rs.getString("Bloodbanknamee") + "</strong><br>");
                                out.println("Address: " + rs.getString("address") + "<br>");
                                out.println("Contact: " + rs.getString("contact") + "</li><br>");
                            }
                            out.println("</ul>");
                        }
                    } catch (Exception e) {
                        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                        e.printStackTrace();
                    } finally {
                        // Close resources
                        if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
                        if (pstmt != null) try { pstmt.close(); } catch (SQLException ignored) {}
                        if (conn != null) try { conn.close(); } catch (SQLException ignored) {}
                    }
                }
            %>
        </div>
    </div>

     <footer class="footer">
      <div class="social-icons-container">
        <div class="social-icons">
          <a href="https://facebook.com"
            ><img
              src="images/ff.jpeg"
              alt="Facebook"
              width="30px"
              height="30px"
          /></a>
          <a href="https://instagram.com"
            ><img
              src="images/insta.jpeg"
              alt="Instagram"
              width="30px"
              height="30px"
          /></a>
          <a href="https://youtube.com"
            ><img
              src="images/youtube.jpeg"
              alt="YouTube"
              width="30px"
              height="30px"
          /></a>
          <a href="https://twitter.com"
            ><img
              src="images/twitter.jpeg"
              alt="Twitter"
              width="30px"
              height="30px"
          /></a>
          <a href="https://linkedin.com"
            ><img
              src="images/linked.jpeg"
              alt="LinkedIn"
              width="30px"
              height="30px"
          /></a>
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
