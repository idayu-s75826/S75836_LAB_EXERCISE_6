<%-- 
    Document   : login
    Created on : May 13, 2026, 7:13:41 PM
    Author     : Alia Idayu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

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
            width: 350px;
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

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 10px;
            border: 1px solid #f9a8d4;
            background: #fff7fb;
            box-sizing: border-box;
        }

        input:focus {
            outline: none;
            border-color: #ec4899;
        }

        .btn {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #ec4899, #db2777);
            color: white;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        .error {
            color: red;
        }
    </style>
</head>

<body>

<div class="box">

<h2>Login System</h2>

<%
    String msg = request.getParameter("msg");
    if(msg != null){
%>
    <p class="error"><%= msg %></p>
<%
    }
%>

<form action="doLogin.jsp" method="post">

    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>

    <button type="submit" class="btn">Login</button>

</form>

</div>

</body>
</html>