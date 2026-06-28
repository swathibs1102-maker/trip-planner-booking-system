<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>View Feedbacks</title>

    <style>
        body{
            font-family: Arial;
            background: #eef2f3;
            padding: 20px;
        }

        h2{
            text-align: center;
        }

        table{
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background: white;
        }

        th, td{
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th{
            background: #333;
            color: white;
        }

        tr:nth-child(even){
            background: #f2f2f2;
        }

        .btn{
            display: block;
            width: 150px;
            margin: 20px auto;
            text-align: center;
            padding: 10px;
            background: green;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

<h2>All Feedbacks</h2>

<%
    Connection con = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/tripplanner", 
            "root", 
            "admin@123"
        );

        st = con.createStatement();
        rs = st.executeQuery("SELECT * FROM feedbacks ORDER BY feedbackid DESC");
%>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Rating</th>
        <th>Message</th>
    </tr>

<%
        while(rs.next()){
%>
    <tr>
        <td><%= rs.getInt("feedbackid") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("rating") %></td>
        <td><%= rs.getString("message") %></td>
    </tr>
<%
        }
    } catch(Exception e) {
%>
    <h3 style="color:red; text-align:center;">
        Error: <%= e.getMessage() %>
    </h3>
<%
    } finally {
        if(rs != null) rs.close();
        if(st != null) st.close();
        if(con != null) con.close();
    }
%>

</table>

<a class="btn" href="feedbackprocess.jsp">Back to Dashboardss</a>

</body>
</html>