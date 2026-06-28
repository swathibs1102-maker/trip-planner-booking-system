<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Create Account | Trip Planner</title>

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
    linear-gradient(rgba(0,0,0,0.80),rgba(0,0,0,0.80)),
    url('https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=1600&q=80')
    no-repeat center center/cover;

    display:flex;
    justify-content:center;
    align-items:center;
}

.container{

    width:520px;

    background:rgba(15,23,42,0.88);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:45px;

    border:1px solid rgba(255,255,255,0.1);

    box-shadow:0px 15px 40px rgba(0,0,0,0.7);

    color:white;
}

.logo{
    text-align:center;
    font-size:60px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    font-size:38px;
    margin-bottom:10px;
}

.subtitle{
    text-align:center;
    color:#cbd5e1;
    margin-bottom:30px;
    font-size:15px;
}

.input-box{
    margin-bottom:18px;
}

.input-box input{

    width:100%;

    padding:15px;

    border:none;

    border-radius:12px;

    background:#1e293b;

    color:white;

    font-size:16px;

    outline:none;

    transition:0.3s;
}

.input-box input:focus{

    border:1px solid #38bdf8;

    box-shadow:0px 0px 12px rgba(56,189,248,0.5);
}

button{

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

button:hover{

    transform:translateY(-3px);

    box-shadow:0px 10px 20px rgba(14,165,233,0.4);
}

.login-link{

    text-align:center;

    margin-top:25px;

    color:#cbd5e1;
}

.login-link a{

    color:#38bdf8;

    text-decoration:none;

    font-weight:bold;
}

.login-link a:hover{

    text-decoration:underline;
}

.features{

    margin-top:25px;

    text-align:center;

    color:#94a3b8;

    line-height:2;
}

.footer{

    margin-top:20px;

    text-align:center;

    color:#64748b;

    font-size:13px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">
✈️
</div>

<h2>Create Account</h2>

<p class="subtitle">
Join Trip Planner and explore amazing destinations around the world
</p>

<form action="registerprocess.jsp" method="post">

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
<input type="password"
name="password"
placeholder="🔒 Create Password"
minlength="8"
required>
</div>

<div class="input-box">
<input type="tel"
name="phone"
placeholder="📱 Mobile Number"
pattern="[0-9]{10}"
required>
</div>

<button type="submit">

Create Account

</button>

</form>

<div class="login-link">

Already have an account?

<a href="login.jsp">

Login Here

</a>

</div>

<div class="features">

🌍 20+ Travel Destinations<br>

<!--🏨 Premium Hotel Booking<br>-->

🚌 Safe Transportation<br>

💳 Secure Online Payments

</div>

<div class="footer">

© 2026 Smart Trip Planner

</div>

</div>

</body>
</html>