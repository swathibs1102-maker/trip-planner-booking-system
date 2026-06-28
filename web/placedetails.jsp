<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Place Details - Smart Trip Planner</title>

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

    padding:20px;

    text-align:center;

    box-shadow:0 4px 15px rgba(0,0,0,0.4);
}

.header h1{

    color:#38bdf8;

    font-size:38px;
}

.container{

    width:90%;

    max-width:1000px;

    margin:40px auto;
}

.place-card{

    background:#1e293b;

    border-radius:20px;

    padding:40px;

    box-shadow:0 10px 25px rgba(0,0,0,0.5);
}

.place-name{

    text-align:center;

    font-size:45px;

    color:#38bdf8;

    margin-bottom:20px;
}

.sub-title{

    text-align:center;

    color:#cbd5e1;

    font-size:18px;

    margin-bottom:30px;
}

.attractions h2{

    color:#22c55e;

    margin-bottom:20px;

    text-align:center;
}

.attraction{

    background:#334155;

    padding:18px;

    margin-bottom:15px;

    border-radius:12px;

    font-size:20px;

    transition:0.3s;
}

.attraction:hover{

    transform:translateX(10px);

    background:#475569;
}

.price-box{

    margin-top:30px;

    text-align:center;

    padding:20px;

    background:#111827;

    border-radius:15px;
}

.price{

    color:#22c55e;

    font-size:35px;

    font-weight:bold;
}

.btn{

    width:100%;

    padding:16px;

    margin-top:25px;

    border:none;

    border-radius:12px;

    background:linear-gradient(
    90deg,
    #2563eb,
    #06b6d4);

    color:white;

    font-size:20px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    transform:translateY(-3px);
}

.back-btn{

    width:100%;

    padding:16px;

    margin-top:15px;

    border:none;

    border-radius:12px;

    background:#374151;

    color:white;

    font-size:18px;

    cursor:pointer;
}

.back-btn:hover{

    background:#4b5563;
}

a{
    text-decoration:none;
}

.footer{

    margin-top:40px;

    text-align:center;

    padding:20px;

    background:#111827;

    color:#94a3b8;
}

</style>

</head>

<body>

<div class="header">

<h1>✈ Smart Trip Planner</h1>

</div>

<div class="container">

<div class="place-card">

<%

String place=request.getParameter("place");
String amount=request.getParameter("amount");

%>

<div class="place-name">

<%=place%>

</div>

<div class="sub-title">

Explore the most famous attractions in
<%=place%>

</div>

<div class="attractions">

<h2>🌍 Famous Tourist Attractions</h2>

<%

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps=
    con.prepareStatement(
    "select attraction from place_details where place=?");

    ps.setString(1,place);

    ResultSet rs=ps.executeQuery();

    while(rs.next()){

%>

<div class="attraction">

⭐ <%=rs.getString("attraction")%>

</div>

<%

    }

    con.close();

}
catch(Exception e){

    out.println(e);

}

%>

</div>

<div class="price-box">

<h3>Trip Package Price</h3>

<div class="price">

₹ <%=amount%>

</div>

</div>

<a href="booktrip.jsp?place=<%=place%>&amount=<%=amount%>">

<button class="btn">

Book This Trip Now

</button>

</a>

<a href="homepage.jsp">

<button class="back-btn">

Back To Homepage

</button>

</a>

</div>

</div>

<div class="footer">

© 2026 Smart Trip Planner Booking System

</div>

</body>
</html>