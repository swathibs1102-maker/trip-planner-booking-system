<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>

/* RESET */
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
min-height:100vh;
background: linear-gradient(135deg, #0f172a, #1e293b, #0f172a);
color:white;
}

/* HEADER */
.header{
background: rgba(17, 24, 39, 0.85);
backdrop-filter: blur(10px);
padding: 18px 40px;
display:flex;
justify-content:space-between;
align-items:center;
position: sticky;
top:0;
border-bottom:1px solid #334155;
}

.header h1{
color:#38bdf8;
font-size:26px;
}

.logout{
text-decoration:none;
background:#ef4444;
padding:10px 18px;
border-radius:10px;
color:white;
font-weight:bold;
transition:0.3s;
}

.logout:hover{
transform: scale(1.05);
}

/* CONTAINER */
.container{
width:90%;
margin:40px auto;
}

/* CARDS */
.cards{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
gap:25px;
}

.card{
background: rgba(30, 41, 59, 0.85);
padding:30px;
border-radius:18px;
text-align:center;
border:1px solid #334155;
transition:0.3s;
}

.card:hover{
transform: translateY(-8px);
border-color:#38bdf8;
}

.card h2{
font-size:40px;
color:#38bdf8;
margin-bottom:10px;
}

/* ACTION BUTTONS */
.section-title{
margin-top:40px;
margin-bottom:15px;
font-size:20px;
color:#93c5fd;
}

.actions{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
gap:20px;
}

.btn{
display:block;
text-decoration:none;
background: linear-gradient(135deg, #0284c7, #0ea5e9);
color:white;
padding:18px;
text-align:center;
border-radius:14px;
font-size:17px;
font-weight:bold;
transition:0.3s;
}

.btn:hover{
transform: scale(1.05);
}

</style>

</head>

<body>

<div class="header">
    <h1>🚀 Admin Dashboard</h1>
    <a href="logout.jsp" class="logout">Logout</a>
</div>

<div class="container">

    <!-- STATS -->
    <div class="cards">

        <div class="card">
            <h2>20+</h2>
            <p>Total Trips</p>
        </div>

        <div class="card">
            <h2>100+</h2>
            <p>Total Users</p>
        </div>

        <div class="card">
            <h2>25+</h2>
            <p>Total Bookings</p>
        </div>

    </div>

    <!-- ACTIONS -->
    <div class="section-title">Quick Actions</div>

    <div class="actions">

        <a href="addtrip.jsp" class="btn">➕ Add Trip</a>

        <a href="viewtrips.jsp" class="btn">🌍 View Trips</a>

        <a href="viewbookings.jsp" class="btn">📋 View Bookings</a>

        <a href="viewusers.jsp" class="btn">👥 View Users</a>

        <a href="viewfeedback.jsp" class="btn">⭐ View Feedback</a>

    </div>

</div>

</body>
</html>