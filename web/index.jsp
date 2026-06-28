<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Trip Planner</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
height:100vh;
background:url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1600') no-repeat center center/cover;
display:flex;
justify-content:center;
align-items:center;
position:relative;
}

.overlay{
position:absolute;
top:0;
left:0;
width:100%;
height:100%;
background:rgba(0,0,0,0.45);
}

.container{
position:relative;
z-index:1;
width:650px;
padding:50px;
text-align:center;
background:rgba(255,255,255,0.15);
backdrop-filter:blur(10px);
border-radius:20px;
box-shadow:0 8px 25px rgba(0,0,0,0.4);
color:white;
}

h1{
font-size:60px;
margin-bottom:15px;
}

.subtitle{
font-size:24px;
margin-bottom:15px;
}

.description{
font-size:18px;
line-height:1.6;
margin-bottom:35px;
}

.btn{
display:block;
width:100%;
padding:16px;
margin-top:15px;
border:none;
border-radius:10px;
font-size:22px;
cursor:pointer;
text-decoration:none;
font-weight:bold;
transition:0.3s;
}

.register{
background:#ff9800;
color:white;
}

.register:hover{
background:#e68900;
}

.login{
background:#2196f3;
color:white;
}

.login:hover{
background:#0b7dda;
}

.admin{
background:#28a745;
color:white;
}

.admin:hover{
background:#1f8a38;
}

.features{
margin-top:35px;
font-size:17px;
line-height:2;
}

.footer{
margin-top:30px;
font-size:15px;
opacity:0.9;
}

</style>

</head>

<body>

<div class="overlay"></div>

<div class="container">

<h1>🌍 Smart Trip Planner Booking System</h1>

<p class="subtitle">
Plan Your Dream Vacation Easily
</p>

<p class="description">
Discover amazing destinations around the world,
book travel packages, and enjoy unforgettable
holiday experiences with comfort and convenience.
</p>

<a href="register.jsp" class="btn register">
Create Account
</a>

<a href="login.jsp" class="btn login">
Customer Login
</a>

<a href="adminhome.jsp" class="btn admin">
Admin Login
</a>

<div class="features">

<h3>Why Choose Us?</h3>

✈ Easy and Fast Trip Booking<br>

🌍 Wide Range of Tourist Destinations<br>

📋 Hassle-Free Travel Planning<br>

⭐ Convenient User Experience<br>

💳 Secure Online Payment

</div>
<div class="footer">

© 2026 Trip Planner Booking System<br>
Developed by Swathi

</div>

</div>

</body>
</html>