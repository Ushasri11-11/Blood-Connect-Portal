<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In Form</title>
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        body::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-image: url('images/signup back.jpg'); /* Replace with your image path */
        background-size: cover;
        background-position: center;
        opacity: 0.3; /* Adjust opacity to make it slightly visible */
        z-index: -1;
      }

        

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8f9fa;
        }

        .signin-container {
            background: #fff;
            padding: 30px;
            width: 350px;
            border: 3px solid black; /* Black border */
            border-radius: 10px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        h2 {
            color: #000;
            margin-bottom: 20px;
            font-size: 24px;
        }

        .input-field {
            position: relative;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            background: gainsboro;
            border-radius: 10px;
            padding: 12px;
        }

        .input-field i {
            color: black;
            font-size: 18px;
            margin-right: 10px;
        }

        .input-field input {
            width: 100%;
            background: transparent;
            border: none;
            outline: none;
            color: black;
            font-size: 16px;
        }

        ::placeholder {
            color: black;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #00e6e6;
            border: none;
            border-radius: 10px;
            color: #1e1e2d;
            font-size: 18px;
            cursor: pointer;
            transition: 0.3s;
            font-weight: bold;
        }

        .btn:hover {
            background: #00cccc;
        }

        .home-link {
            display: block;
            margin-top: 15px;
            text-decoration: none;
            font-size: 14px;
            color: #007bff;
        }

        .home-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="signin-container">
        <h2>Blood Connect Portal</h2>
        <form action=" " method="POST">
            <div class="input-field">
                <i class="fas fa-user"></i> <!-- Username Icon -->
                <input type="text" name="username" placeholder="Username" required>
            </div>
            <div class="input-field">
                <i class="fas fa-lock"></i> <!-- Password Icon -->
                <input type="password" name="password" placeholder="Password" required>
            </div>
            <button type="submit"name="submit" class="btn">Sign In</button>
        </form><br>

        <a href="forgotpass.jsp" class="">ForgotPassword</a>
    </div>
	<%@page import="java.sql.*"%>
	
<%
if (request.getParameter("submit") != null) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        out.println("<script>console.log('Form Submitted');</script>"); // Debugging log
        out.println("<script>console.log('Username: " + username + "');</script>");
        out.println("<script>console.log('Password: " + password + "');</script>");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");
        String query = "SELECT * FROM freshuser WHERE Namee = ? AND pass = ?"; 
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, username);
        pst.setString(2, password); // Consider hashing the password before comparison
        ResultSet rs = pst.executeQuery();

       if (rs.next()) {
                out.println("<script>console.log('Login Successful');</script>");
                HttpSession userSession = request.getSession();
                userSession.setAttribute("username", username);
                
                // ✅ Step 5: Redirect to the Home Page
                response.sendRedirect("home.jsp");
}else {
            %>
            <script>alert("Login failed"); window.location.href="login.jsp";</script>
            <%
        }
        rs.close();
        pst.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
 }
%>
	</body>
	</html>