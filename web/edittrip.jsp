<%@page import="java.sql.*"%>
<%
String id = request.getParameter("id");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/tripplanner","root","admin@123");

PreparedStatement ps =
con.prepareStatement("select * from trips where tripid=?");

ps.setString(1,id);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Trip</title>

<style>

body{
font-family:Arial;
background:#0f172a;
color:white;
padding:40px;
}

.container{
width:500px;
margin:auto;
background:#111827;
padding:25px;
border-radius:10px;
}

input,textarea{
width:100%;
padding:10px;
margin-top:10px;
margin-bottom:15px;
}

button{
background:#22c55e;
color:white;
border:none;
padding:10px 20px;
cursor:pointer;
}

</style>

</head>
<body>

<div class="container">

<h2>Edit Trip</h2>

<form action="updatetrip.jsp" method="post">

<input type="hidden"
name="tripid"
value="<%=rs.getInt("tripid")%>">

<label>Place</label>
<input type="text"
name="place"
value="<%=rs.getString("place")%>">

<label>Days</label>
<input type="number"
name="days"
value="<%=rs.getInt("days")%>">

<label>Amount</label>
<input type="number"
name="amount"
value="<%=rs.getDouble("amount")%>">

<label>Description</label>

<textarea name="description"><%=rs.getString("description")%></textarea>

<button type="submit">
Update Trip
</button>

</form>

</div>

</body>
</html>