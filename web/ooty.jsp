<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Smart Trip Planner</title>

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
    width:100%;
    padding:20px 40px;
    background:#111827;
    display:flex;
    justify-content:space-between;
    align-items:center;
    position:sticky;
    top:0;
    z-index:1000;
}

.header h1{
    color:#38bdf8;
    font-size:35px;
}

.header-right a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-size:17px;
}

.header-right a:hover{
    color:#38bdf8;
}

.hero{
    height:500px;

    background:
    linear-gradient(rgba(0,0,0,0.5),rgba(0,0,0,0.5)),
    url('https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=1600');

    background-size:cover;
    background-position:center;

    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
}

.hero h2{
    font-size:65px;
    margin-bottom:15px;
}

.hero p{
    font-size:24px;
}

.search-box{
    text-align:center;
    margin:40px;
}

.search-box input{
    width:70%;
    padding:16px;
    border:none;
    border-radius:50px;
    font-size:16px;
}

.trip-container{
    width:90%;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(330px,1fr));
    gap:30px;
    padding-bottom:50px;
}

.card{
    background:#1e293b;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 10px 20px rgba(0,0,0,0.4);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card img{
    width:100%;
    height:250px;
    object-fit:cover;
}

.card-content{
    padding:20px;
}

.card-content h3{
    color:#38bdf8;
    margin-bottom:10px;
    font-size:28px;
}

.card-content p{
    color:#d1d5db;
    margin-top:8px;
}

.price{
    color:#22c55e;
    font-size:24px;
    font-weight:bold;
}

.btn{
    width:100%;
    padding:14px;
    margin-top:15px;
    border:none;
    border-radius:10px;
    background:linear-gradient(90deg,#2563eb,#06b6d4);
    color:white;
    font-size:17px;
    cursor:pointer;
}

.btn:hover{
    opacity:0.9;
}

.footer{
    text-align:center;
    padding:25px;
    background:#111827;
    margin-top:30px;
}

</style>

</head>

<body>

<div class="header">

<h1>✈ Smart Trip Planner</h1>

<div class="header-right">

<b>Welcome, <%=session.getAttribute("user")%></b>

<a href="about.jsp">About</a>

<a href="contact.jsp">Contact</a>

<a href="mybookings.jsp">My Bookings</a>

<a href="feedback.jsp">Feedback</a>

<a href="logout.jsp">Logout</a>

</div>

</div>

<div class="hero">

<h2>Discover Your Next Adventure</h2>

<p>Explore Amazing Destinations Across India & Beyond</p>

</div>

<div class="search-box">

<input
type="text"
id="searchInput"
placeholder="Search Tourist Places..."
onkeyup="searchTrips()">

</div>

<div class="trip-container" id="tripContainer">

<%

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    Statement st=con.createStatement();

    ResultSet rs=st.executeQuery(
    "select * from trips");

    while(rs.next()){

%>

<div class="card">

<img src="images/<%=rs.getString("place").toLowerCase()%>.jpg">

<div class="card-content">

<h3><%=rs.getString("place")%></h3>

<p>
<b>Duration:</b>
<%=rs.getInt("days")%> Days
</p>

<p class="price">
₹ <%=rs.getDouble("amount")%>
</p>

<p>
<%=rs.getString("description")%>
</p>

<a href="placedetails.jsp?place=<%=rs.getString("place")%>&amount=<%=rs.getDouble("amount")%>">

<button class="btn">

View Details

</button>

</a>

</div>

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

<div class="footer">

© 2026 Smart Trip Planner Booking System

</div>

<script>

function searchTrips(){

let input=
document.getElementById("searchInput")
.value.toLowerCase();

let cards=
document.getElementsByClassName("card");

for(let i=0;i<cards.length;i++){

let title=
cards[i].getElementsByTagName("h3")[0];

if(title.innerHTML.toLowerCase()
.indexOf(input)>-1){

cards[i].style.display="block";

}
else{

cards[i].style.display="none";

}

}

}

</script>

</body>
</html>