<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Feedback | Trip Planner</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:
    linear-gradient(rgba(0,0,0,0.75),rgba(0,0,0,0.75)),
    url('https://images.unsplash.com/photo-1500530855697-b586d89ba3ee')
    no-repeat center center/cover;
    background-size:cover;
}

.header{
    text-align:center;
    padding:60px 20px;
    color:white;
}

.header h1{
    font-size:55px;
    margin-bottom:10px;
}

.header p{
    font-size:20px;
    color:#d1d5db;
}

.container{
    width:550px;
    margin:20px auto 50px;
    background:rgba(15,23,42,0.90);
    backdrop-filter:blur(15px);
    padding:40px;
    border-radius:25px;
    border:1px solid rgba(255,255,255,0.1);
    box-shadow:0 15px 40px rgba(0,0,0,0.5);
    color:white;
}

.container h2{
    text-align:center;
    margin-bottom:25px;
    color:#38bdf8;
}

.input-box{
    margin-bottom:18px;
}

.input-box input,
.input-box textarea,
.input-box select{
    width:100%;
    padding:15px;
    border:none;
    border-radius:12px;
    background:#1e293b;
    color:white;
    font-size:15px;
    outline:none;
}

.input-box input:focus,
.input-box textarea:focus,
.input-box select:focus{
    border:1px solid #38bdf8;
}

.input-box textarea{
    height:120px;
    resize:none;
}

.rating{
    text-align:center;
    font-size:28px;
    margin-bottom:20px;
}

.btn{
    width:100%;
    padding:15px;
    border:none;
    border-radius:12px;
    background:linear-gradient(135deg,#0ea5e9,#0284c7);
    color:white;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    transform:translateY(-2px);
}

.home-btn{
    text-align:center;
    margin-top:25px;
}

.back-btn{
    padding:12px 30px;
    border:none;
    border-radius:10px;
    background:#334155;
    color:white;
    cursor:pointer;
    font-size:15px;
}

.back-btn:hover{
    background:#475569;
}

.stats{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:15px;
    margin-top:25px;
}

.stat{
    background:#1e293b;
    padding:15px;
    text-align:center;
    border-radius:12px;
}

.stat h3{
    color:#38bdf8;
}

.footer{
    text-align:center;
    color:white;
    padding:20px;
    margin-top:20px;
}

</style>

</head>

<body>

<div class="header">

<h1>⭐ Customer Feedback</h1>

<p>Help us improve your travel experience</p>

</div>

<div class="container">

<h2>Share Your Experience</h2>

<form action="feedbackprocess.jsp" method="post">

<div class="input-box">

<input type="text"
name="name"
placeholder="👤 Full Name"
required>

</div>

<div class="input-box">

<input type="email"
name="email"
placeholder="📧 Email Address"
required>

</div>

<div class="input-box">

<select name="rating" required>

<option value="">
Select Rating
</option>

<option>⭐⭐⭐⭐⭐ Excellent</option>
<option>⭐⭐⭐⭐ Very Good</option>
<option>⭐⭐⭐ Good</option>
<option>⭐⭐ Average</option>
<option>⭐ Poor</option>

</select>

</div>

<div class="rating">

⭐⭐⭐⭐⭐

</div>

<div class="input-box">

<textarea
name="message"
placeholder="Write your feedback here..."
required></textarea>

</div>

<button class="btn" type="submit">

Submit Feedback

</button>

</form>

<div class="stats">

<div class="stat">
<h3>100+</h3>
<p>Happy Travelers</p>
</div>

<div class="stat">
<h3>20+</h3>
<p>Destinations</p>
</div>

<div class="stat">
<h3>4.8★</h3>
<p>Average Rating</p>
</div>

</div>

<div class="home-btn">

<a href="homepage.jsp">

<button type="button" class="back-btn">

← Back To Homepage

</button>

</a>

</div>

</div>

<div class="footer">

© 2026 Trip Planner | Explore • Travel • Enjoy

</div>

</body>
</html>