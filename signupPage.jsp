<%@ page import="java.sql.*" %>
<%
    String message = ""; 
    String redirectScript = ""; 

    // Get data from form
    String namm = request.getParameter("name");
    String mail = request.getParameter("email");
    String celll = request.getParameter("cell");
    String depart = request.getParameter("department");
    String ddob = request.getParameter("dob");
    String addresss = request.getParameter("address");
    String passss = request.getParameter("password");

    // If form submitted
    if (namm != null && mail != null && celll != null && depart != null && ddob != null && addresss != null && passss != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");
            PreparedStatement pst = con.prepareStatement("INSERT INTO freshuser (Namee, email, phoneee, bloodgroup, dateofbirth, address, pass) VALUES (?, ?, ?, ?, ?, ?, ?)");

            pst.setString(1, namm);
            pst.setString(2, mail);
            pst.setString(3, celll);
            pst.setString(4, depart);
            pst.setString(5, ddob);
            pst.setString(6, addresss);
            pst.setString(7, passss);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                message = "Details stored successfully!";
                redirectScript = "<script>setTimeout(function(){ window.location.href='home.jsp'; }, 2000);</script>";
            } else {
                message = "Details not stored.";
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Blood Connect Signup</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: white;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .form-container {
            background: linear-gradient(135deg, #ff8a80, #ffcc80, #8c9eff, #80d8ff);
            border-radius: 20px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            width: 500px; 
            height: 470px;
            text-align: left;
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-group {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .form-group label {
            width: 150px;
            font-weight: bold;
        }

        .form-group input,
        .form-group select {
            flex: 1;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        h1 {
            color: #0d47a1;
            font-size: 22px;
            margin-bottom: 15px;
            text-align: center;
        }

        #sign-in-btn {
            background: #0d47a1;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin-top: 10px;
        }

        #sign-in-btn:hover {
            background: #1976d2;
        }

        .bubbles {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            top: 0;
            left: 0;
            pointer-events: none;
        }

        .bubbles span {
            position: absolute;
            width: 20px;
            height: 20px;
            background: rgba(255, 255, 255, 0.5);
            border-radius: 50%;
            bottom: -10px;
            animation: rise 6s infinite linear;
        }

        @keyframes rise {
            0% { transform: translateY(0); opacity: 1; }
            100% { transform: translateY(-400px); opacity: 0; }
        }

        .bubbles span:nth-child(1) { left: 15%; animation-duration: 5s; animation-delay: 1s; }
        .bubbles span:nth-child(2) { left: 35%; animation-duration: 4s; animation-delay: 2s; }
        .bubbles span:nth-child(3) { left: 55%; animation-duration: 6s; animation-delay: 1.5s; }
        .bubbles span:nth-child(4) { left: 75%; animation-duration: 5s; animation-delay: 3s; }
        .bubbles span:nth-child(5) { left: 90%; animation-duration: 4s; animation-delay: 2.5s; }

    </style>
</head>
<body>

<div class="form-container">
    <h1>WELCOME TO BLOOD CONNECT PORTAL</h1>
    <form action="signupPage.jsp" method="POST">
        <div class="form-group">
            <label>Name:</label>
            <input type="text" name="name" required />
        </div>

        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email" required />
        </div>

        <div class="form-group">
            <label>Phone Number:</label>
            <input type="tel" name="cell" required />
        </div>

        <div class="form-group">
            <label>Blood Group:</label>
            <select name="department" required>
                <option value="">Select Group</option>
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

        <div class="form-group">
            <label>Date of Birth:</label>
            <input type="date" name="dob" required />
        </div>

        <div class="form-group">
            <label>Address:</label>
            <input type="text" name="address" required />
        </div>

        <div class="form-group">
            <label>Create Password:</label>
            <input type="password" name="password" required />
        </div>

        <center><button type="submit" id="sign-in-btn">Sign In</button></center>
    </form>
</div>

<div class="bubbles">
    <span></span><span></span><span></span><span></span><span></span>
</div>

<script>
    window.onload = function() {
        var msg = "<%= message %>";
        if (msg !== "") {
            alert(msg);
        }
    };
</script>

<%= redirectScript %>

</body>
</html>
