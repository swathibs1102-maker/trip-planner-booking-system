<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Customer Login - Trip Planner</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    height:100vh;

    background:
    linear-gradient(rgba(0,0,0,0.75),rgba(0,0,0,0.75)),
    url('https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=1600')
    no-repeat center center/cover;

    display:flex;
    justify-content:center;
    align-items:center;
}

.container{

    width:500px;

    padding:45px;

    background:rgba(20,20,20,0.85);

    backdrop-filter:blur(12px);

    border-radius:20px;

    border:1px solid rgba(255,255,255,0.1);

    box-shadow:0 0 35px rgba(0,0,0,0.8);

    color:white;
}

.logo{

    text-align:center;

    font-size:65px;

    margin-bottom:10px;
}

h2{

    text-align:center;

    font-size:38px;

    margin-bottom:10px;

    color:#ffffff;
}

.subtitle{

    text-align:center;

    color:#cccccc;

    margin-bottom:30px;

    font-size:16px;
}

.input-box{

    margin-bottom:20px;
}

.input-box label{

    display:block;

    margin-bottom:8px;

    font-weight:bold;

    color:#e0e0e0;
}

.input-box input{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    background:#2b2b2b;

    color:white;

    font-size:16px;

    outline:none;
}

.input-box input:focus{

    border:1px solid #00b4d8;
}

.hint{

    font-size:13px;

    color:#999;

    margin-top:5px;

    display:block;
}

button{

    width:100%;

    padding:15px;

    border:none;

    border-radius:10px;

    background:#00b4d8;

    color:white;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

button:hover{

    background:#0096c7;

    transform:translateY(-3px);
}

.register-link{

    text-align:center;

    margin-top:25px;

    color:#cccccc;
}

.register-link a{

    color:#00b4d8;

    text-decoration:none;

    font-weight:bold;
}

.register-link a:hover{

    text-decoration:underline;
}

.footer{

    text-align:center;

    margin-top:25px;

    color:#888;

    font-size:13px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">
🌍
</div>

<h2>Customer Login</h2>

<p class="subtitle">
Access Your Travel Dashboard
</p>

<form action="loginprocess.jsp" method="post">

<div class="input-box">

<label>Email Address</label>

<input
type="email"
name="email"
placeholder="Enter Your Email Address"
required>

</div>

<div class="input-box">

<label>Password</label>

<input
type="password"
name="password"
placeholder="Enter Your Password"
required>

<span class="hint">
Password must contain at least 8 characters
</span>

</div>

<button type="submit">

Login To Account

</button>

</form>

<div class="register-link">

Don't have an account?

<a href="register.jsp">

Create Account

</a>

</div>

<div class="footer">

© 2026 Smart Trip Planner System

</div>

</div>

</body>
</html>