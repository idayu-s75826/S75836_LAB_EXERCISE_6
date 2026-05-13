<%-- 
    Document   : processUser
    Created on : May 13, 2026, 7:10:29 PM
    Author     : Alia Idayu
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Process User</title>

    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: linear-gradient(135deg, #ffe4ec, #fff0f5);

            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box {
            width: 380px;
            background: white;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 10px 25px rgba(244, 114, 182, 0.25);
            border: 1px solid #fbcfe8;
            text-align: center;
        }

        h2 {
            color: #db2777;
        }

        p {
            color: #444;
        }

        a {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            background: linear-gradient(135deg, #ec4899, #db2777);
            color: white;
            padding: 10px 15px;
            border-radius: 10px;
        }

        a:hover {
            opacity: 0.9;
        }

        .error {
            color: red;
        }
    </style>
</head>

<body>

<div class="box">

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String firstname = request.getParameter("firstname");
    String lastname = request.getParameter("lastname");

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/csa3023",
            "root",
            ""
        );

        String sql = "INSERT INTO userprofile VALUES (?, ?, ?, ?)";
        ps = conn.prepareStatement(sql);

        ps.setString(1, username);
        ps.setString(2, password);
        ps.setString(3, firstname);
        ps.setString(4, lastname);

        int i = ps.executeUpdate();

        if(i > 0){
%>

            <h2>Success!</h2>
            <p>User registered successfully.</p>
            <a href="login.jsp">Go to Login</a>

<%
        }

    } catch(Exception e){
%>

        <h2 class="error">Error</h2>
        <p class="error"><%= e.getMessage() %></p>
        <a href="insertUser.html">Try Again</a>

<%
    } finally {
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>

</div>

</body>
</html>