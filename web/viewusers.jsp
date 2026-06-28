<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>View Users</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
background:#0f172a;
color:white;
}

.header{
background:#111827;
padding:25px;
text-align:center;
}

.header h1{
color:#38bdf8;
font-size:35px;
}

.container{
width:95%;
margin:30px auto;
}

table{
width:100%;
border-collapse:collapse;
background:white;
color:black;
border-radius:15px;
overflow:hidden;
box-shadow:0 0 20px rgba(0,0,0,0.3);
}

th{
background:#0284c7;
color:white;
padding:15px;
}

td{
padding:14px;
text-align:center;
border-bottom:1px solid #ddd;
}

tr:hover{
background:#f1f5f9;
}

.back{
display:block;
width:250px;
margin:30px auto;
text-align:center;
text-decoration:none;
background:#0284c7;
color:white;
padding:15px;
border-radius:10px;
font-weight:bold;
}

.back:hover{
background:#0369a1;
}

</style>

</head>

<body>

<div class="header">

<h1>👥 Registered Users</h1>

</div>

<div class="container">

<table>

<tr>

<th>User ID</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>

</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/tripplanner",
"root",
"admin@123");

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from users1");

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("userid")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("phone")%></td>

</tr>

<%

}

}
catch(Exception e){

out.println(e);

}

%>

</table>

<a href="admindashboard.jsp" class="back">

⬅ Back To Dashboard

</a>

</div>

</body>
</html>