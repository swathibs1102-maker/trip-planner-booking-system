<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String username = (String)session.getAttribute("user");

if(username == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<title>My Bookings - Trip Planner</title>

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
    min-height:100vh;
}

.header{
    background:linear-gradient(135deg,#0f172a,#1e293b,#334155);
    padding:30px;
    text-align:center;
}

.container{
    width:95%;
    max-width:1200px;
    margin:30px auto;
}

.card{
    background:#1e293b;
    padding:25px;
    border-radius:15px;
    box-shadow:0 0 15px rgba(0,0,0,0.4);
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#38bdf8;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#0284c7;
    padding:15px;
}

td{
    padding:15px;
    text-align:center;
    border-bottom:1px solid #334155;
}

tr:hover{
    background:#334155;
}

.price{
    color:#22c55e;
    font-weight:bold;
}

.empty{
    text-align:center;
    padding:20px;
    color:#cbd5e1;
}

.btn{
    display:inline-block;
    margin-top:20px;
    padding:12px 25px;
    background:#0284c7;
    color:white;
    text-decoration:none;
    border-radius:8px;
}

.btn:hover{
    background:#0369a1;
}

.action{
    text-align:center;
}

</style>

</head>

<body>

<div class="header">
    <h1>📖 My Bookings</h1>
    <p>Welcome, <%=username%></p>
</div>

<div class="container">

<div class="card">

<h2>Your Booked Trips</h2>

<table>

<tr>
    <th>Booking ID</th>
    <th>Destination</th>
    <th>Persons</th>
    <th>Travel Date</th>
    <th>Total Amount</th>
</tr>

<%

boolean found = false;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM bookings WHERE LOWER(username)=LOWER(?)");

    ps.setString(1, username);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        found = true;
%>

<tr>
    <td><%=rs.getInt("bookingid")%></td>
    <td><%=rs.getString("place")%></td>
    <td><%=rs.getInt("persons")%></td>
    <td><%=rs.getString("traveldate")%></td>
    <td class="price">₹ <%=rs.getDouble("totalamount")%></td>
</tr>

<%
    }

    if(!found){
%>

<tr>
<td colspan="5" class="empty">
No Bookings Found
</td>
</tr>

<%
    }

    con.close();

}catch(Exception e){
%>

<tr>
<td colspan="5" class="empty">
Error : <%=e.getMessage()%>
</td>
</tr>

<%
}
%>

</table>

<div class="action">
<a href="homepage.jsp" class="btn">
🏠 Back To Homepage
</a>
</div>

</div>

</div>

</body>
</html>