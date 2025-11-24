<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }
        input[type="text"], input[type="submit"] {
            padding: 10px;
            margin: 10px 0;
            width: 90%;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
            font-weight: bold;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        .message {
            margin-top: 20px;
            font-size: 18px;
            color: #333;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Forgot Password</h2>
    
    <form method="post">
        <input type="text" name="namee" placeholder="Enter Your Namee" required>
        <input type="submit" value="Find Password">
    </form>
   
   

    <%
        String namee = request.getParameter("namee");
        if (namee != null) {
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bloodbank", "root", "");

                stmt = conn.createStatement();
                String sql = "SELECT pass FROM freshuser WHERE Namee = '" + namee + "'";
                rs = stmt.executeQuery(sql);

                if (rs.next()) {
                    String password = rs.getString("pass");
    %>
                    <div class="message">
                        Password for <%= namee %> is: <%= password %><br>
                        <br>

                         <a href="alreadyusrr.jsp" class="">Go To LoginPage</a>
                    </div>
    <%
                } else {
    %>
                    <div class="message" style="color: red;">
                        No user found with that Namee.
                    </div>
    <%
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (stmt != null) stmt.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        }
    %>
</div>

</body>
</html>
