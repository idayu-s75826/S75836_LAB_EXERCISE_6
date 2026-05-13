<%-- 
    Document   : main
    Created on : May 13, 2026, 7:15:53 PM
    Author     : Alia Idayu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Main Page</title>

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
            width: 400px;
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
    </style>
</head>

<body>

<div class="box">

<h2>Welcome</h2>

<%
    String username = (String) session.getAttribute("username");
    String firstname = (String) session.getAttribute("firstname");
    String lastname = (String) session.getAttribute("lastname");
%>

<p><b>Username:</b> <%= username %></p>
<p><b>First Name:</b> <%= firstname %></p>
<p><b>Last Name:</b> <%= lastname %></p>

<a href="login.jsp">Logout</a>

</div>

</body>
</html>
