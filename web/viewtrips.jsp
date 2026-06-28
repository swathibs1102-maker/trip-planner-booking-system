<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>View Trips</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:linear-gradient(135deg,#0f172a,#1e293b,#0f172a);
    color:white;
    min-height:100vh;
    padding:30px;
}

h2{
    text-align:center;
    color:#38bdf8;
    margin-bottom:25px;
}

.table-container{
    background:#111827;
    padding:20px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#1e293b;
    color:#38bdf8;
    padding:15px;
    text-align:center;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #374151;
}

tr:hover{
    background:#1f2937;
}

.btn{
    display:inline-block;
    padding:8px 12px;
    text-decoration:none;
    border-radius:6px;
    color:white;
    font-size:14px;
    font-weight:bold;
}

.edit{
    background:#0284c7;
}

.delete{
    background:#dc2626;
}

.back{
    display:inline-block;
    margin-top:20px;
    padding:10px 15px;
    background:#22c55e;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
}

.back:hover{
    background:#16a34a;
}

</style>
</head>

<body>

<h2>🌍 View Trips</h2>

<div class="table-container">

<table>

<tr>
    <th>Trip ID</th>
    <th>Place</th>
    <th>Days</th>
    <th>Amount</th>
    <th>Description</th>
    <th>Action</th>
</tr>

<%
try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tripplanner",
        "root",
        "admin@123"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM trips");

    while(rs.next()){
%>

<tr>

    <td><%=rs.getInt("tripid")%></td>

    <td><%=rs.getString("place")%></td>

    <td><%=rs.getInt("days")%></td>

    <td>₹ <%=rs.getDouble("amount")%></td>

    <td><%=rs.getString("description")%></td>

    <td>
        <a href="edittrip.jsp?id=<%=rs.getInt("tripid")%>" class="btn edit">
            Edit
        </a>

        <a href="deletetrip.jsp?id=<%=rs.getInt("tripid")%>" class="btn delete">
            Delete
        </a>
    </td>

</tr>

<%
    }

    con.close();

}catch(Exception e){
%>

<tr>
    <td colspan="6">
        Error : <%=e.getMessage()%>
    </td>
</tr>

<%
}
%>

</table>

</div>

<a href="admindashboard.jsp" class="back">
← Back to Dashboard
</a>

</body>
</html>