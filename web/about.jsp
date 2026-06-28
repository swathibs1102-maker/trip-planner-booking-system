<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>About Us - Smart Trip Planner</title>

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

.hero{

    height:450px;

    background:
    linear-gradient(rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)),
    url('https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=1600');

    background-size:cover;
    background-position:center;

    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;

    text-align:center;
}

.hero h1{

    font-size:70px;

    color:#38bdf8;

    margin-bottom:15px;
}

.hero p{

    font-size:24px;

    color:#e2e8f0;
}

.container{

    width:90%;

    max-width:1200px;

    margin:50px auto;
}

.section{

    background:#1e293b;

    padding:40px;

    border-radius:20px;

    margin-bottom:30px;

    box-shadow:0 10px 25px rgba(0,0,0,0.4);
}

.section h2{

    color:#38bdf8;

    margin-bottom:20px;

    font-size:35px;
}

.section p{

    color:#cbd5e1;

    line-height:1.8;

    font-size:18px;
}

.features{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(250px,1fr));

    gap:20px;

    margin-top:25px;
}

.feature-box{

    background:#334155;

    padding:25px;

    border-radius:15px;

    text-align:center;

    transition:0.3s;
}

.feature-box:hover{

    transform:translateY(-8px);
}

.feature-box h3{

    color:#38bdf8;

    margin-bottom:12px;
}

.feature-box p{

    color:#e2e8f0;
}

.stats{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(220px,1fr));

    gap:20px;

    margin-top:30px;
}

.stat-box{

    background:#1e293b;

    padding:30px;

    border-radius:15px;

    text-align:center;

    box-shadow:0 5px 15px rgba(0,0,0,0.4);
}

.stat-box h2{

    color:#22c55e;

    font-size:35px;

    margin-bottom:10px;
}

.stat-box p{

    color:#cbd5e1;
}

.home-btn{

    text-align:center;

    margin-top:40px;
}

.btn{

    padding:15px 40px;

    border:none;

    border-radius:12px;

    background:linear-gradient(
    90deg,
    #2563eb,
    #06b6d4);

    color:white;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    transform:translateY(-3px);
}

a{
    text-decoration:none;
}

.footer{

    background:#111827;

    color:#94a3b8;

    text-align:center;

    padding:25px;

    margin-top:50px;
}

</style>

</head>

<body>

<div class="hero">

<h1>✈ Smart Trip Planner</h1>

<p>

Travel Beyond Limits • Explore New Destinations

</p>

</div>

<div class="container">

<div class="section">

<h2>Who We Are</h2>

<p>

Smart Trip Planner is an online travel booking platform
that helps travelers discover amazing destinations and
book memorable trips with ease.

We offer carefully designed travel packages covering
transportation, accommodation, sightseeing and travel
assistance to ensure a smooth travel experience.

</p>

</div>

<div class="section">

<h2>Our Mission</h2>

<p>

Our mission is to simplify travel planning and make
vacations more enjoyable through affordable packages,
secure booking services and customer-focused support.

</p>

</div>

<div class="section">

<h2>Why Choose Smart Trip Planner?</h2>

<div class="features">

<div class="feature-box">
<h3>✈ Easy Booking</h3>
<p>Fast and simple online booking process.</p>
</div>

<div class="feature-box">
<h3>🏨 Best Hotels</h3>
<p>Comfortable and trusted accommodation.</p>
</div>

<div class="feature-box">
<h3>🍽 Food Included</h3>
<p>Quality meals during your travel.</p>
</div>

<div class="feature-box">
<h3>🚌 Safe Transport</h3>
<p>Reliable transportation facilities.</p>
</div>

<div class="feature-box">
<h3>🌍 Top Destinations</h3>
<p>Domestic and international tours.</p>
</div>

<div class="feature-box">
<h3>📞 Customer Support</h3>
<p>Friendly support whenever needed.</p>
</div>

</div>

</div>

<div class="stats">

<div class="stat-box">
<h2>20+</h2>
<p>Tour Packages</p>
</div>

<div class="stat-box">
<h2>100%</h2>
<p>Secure Booking</p>
</div>

<div class="stat-box">
<h2>24/7</h2>
<p>Customer Support</p>
</div>

<div class="stat-box">
<h2>Domestic & International</h2>
<p>Destinations Available</p>
</div>

</div>

<div class="home-btn">

<a href="homepage.jsp">

<button class="btn">

🏠 Back To Homepage

</button>

</a>

</div>

</div>

<div class="footer">

© 2026 Smart Trip Planner Booking System

</div>

</body>
</html>