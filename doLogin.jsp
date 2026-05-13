<%-- 
    Document   : doLogin
    Created on : May 13, 2026, 7:14:18?PM
    Author     : Alia Idayu
--%>

<%@page import="java.sql.*"%>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    boolean found = false;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/csa3023",
            "root",
            ""
        );

        String sql = "SELECT * FROM userprofile WHERE username=? AND password=?";
        ps = conn.prepareStatement(sql);

        ps.setString(1, username);
        ps.setString(2, password);

        rs = ps.executeQuery();

        if(rs.next()){
            found = true;

            String fname = rs.getString("firstname");
            String lname = rs.getString("lastname");

            session.setAttribute("username", username);
            session.setAttribute("firstname", fname);
            session.setAttribute("lastname", lname);

            response.sendRedirect("main.jsp");
        } else {
            response.sendRedirect("login.jsp?msg=Invalid username or password..!");
        }

    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>
