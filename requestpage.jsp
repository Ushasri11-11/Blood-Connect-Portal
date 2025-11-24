<%@ page import="java.sql.*" %>
<%
    String message = ""; 
    String redirectScript = ""; 

    String namm = request.getParameter("fullName");
    String mail = request.getParameter("email");
    String phno = request.getParameter("phoneNumber");
    String btype = request.getParameter("bloodType");  // Fixed parameter name
    String reqreason = request.getParameter("requestReason");

    if (namm != null && mail != null && phno != null && btype != null && reqreason != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");
                 PreparedStatement pst = con.prepareStatement("INSERT INTO requestform (namee, emaill, phno, blodtype, reason) VALUES (?, ?, ?, ?, ?)")) { // Fixed SQL

                pst.setString(1, namm);
                pst.setString(2, mail);
                pst.setString(3, phno);
                pst.setString(4, btype);
                pst.setString(5, reqreason);
                
                int rows = pst.executeUpdate();
                if (rows > 0) {
                    message = "Details stored successfully!";
                    redirectScript = "<script>setTimeout(function(){ window.location.href='home.jsp'; }, 2000);</script>";
                } else {
                    message = "Details not stored.";
                }
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Blood Request Form</title>
    <style>        /* Navbar Styling */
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

      body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        margin: 0;
        padding: 0;
      }
   
      .container {
        width: 40%; /* Reduced width */
        margin: 20px auto;
        background-color: white;
        padding: 15px; /* Reduced padding */
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      }
      h2 {
        text-align: center;
      }
      .form-group {
        margin: 12px 0; /* Reduced margin */
      }
      label {
        font-weight: bold;
      }
      input,
      select,
      textarea {
        width: 100%;
        padding: 8px; /* Reduced padding */
        margin: 6px 0; /* Reduced margin */
        border: 1px solid #ccc;
        border-radius: 4px;
      }
      button {
        background-color: blueviolet;
        color: white;
        padding: 12px; /* Reduced padding */
        border: none;
        border-radius: 5px;
        width: 100%;
        font-size: 16px;
        cursor: pointer;
      }
      button:hover {
        background-color: blueviolet;
      }
      body {
        padding-bottom: 60px; /* Adjust based on the footer height */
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

    <div class="container">
        <h2>Request Blood</h2>
        <% if (!message.isEmpty()) { %>
            <p style="color: red;"><%= message %></p>
        <% } %>
        <form action="" method="POST"> <!-- Fixed action -->
            <div class="form-group">
                <label for="fullName">Full Name</label>
                <input type="text" id="fullName" name="fullName" required placeholder="Enter your full name" />
            </div>
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required placeholder="Enter your email address" />
            </div>
            <div class="form-group">
                <label for="phoneNumber">Phone Number</label>
                <input type="tel" id="phoneNumber" name="phoneNumber" required placeholder="Enter your phone number" />
            </div>
            <div class="form-group">
                <label for="bloodType">Blood Type</label>
                <select id="bloodType" name="bloodType" required>
                    <option value="">Select Blood Type</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="A1+">A1+</option>
                    <option value="A1-">A1-</option>
                    <option value="A1B+">A1B+</option>
                    <option value="A1B-">A1B-</option>
                    <option value="A2+">A2+</option>
                    <option value="A2-">A2-</option>
                    <option value="A2B+">A2B+</option>
                    <option value="A2B-">A2B-</option>
                    <option value="AB-">AB-</option>
                    <option value="AB+">AB+</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="Bombay Blood Group">Bombay Blood Group</option>
                    <option value="INRA">INRA</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                </select>
            </div>
            <div class="form-group">
                <label for="requestReason">Reason for Request</label>
                <textarea id="requestReason" name="requestReason" rows="4" placeholder="Explain the reason for the blood request" required></textarea>
            </div>
            <button type="submit">Submit Request</button>
        </form>
    </div>

    <%= redirectScript %> <!-- Script to redirect -->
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
