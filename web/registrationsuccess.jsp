<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Registration Successful</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:linear-gradient(135deg,#0f172a,#1e293b,#0f172a);
}

.container{
width:550px;
padding:50px;
text-align:center;
background:rgba(255,255,255,0.08);
backdrop-filter:blur(15px);
border-radius:25px;
border:1px solid rgba(255,255,255,0.1);
box-shadow:0 15px 40px rgba(0,0,0,0.6);
color:white;
}

.icon{
font-size:80px;
margin-bottom:20px;
}

h1{
color:#22c55e;
margin-bottom:15px;
font-size:40px;
}

p{
font-size:20px;
line-height:1.6;
color:#d1d5db;
margin-bottom:25px;
}

.btn{
display:inline-block;
padding:14px 30px;
background:linear-gradient(135deg,#2563eb,#06b6d4);
color:white;
text-decoration:none;
border-radius:10px;
font-weight:bold;
font-size:18px;
}

.btn:hover{
transform:translateY(-2px);
}

.footer{
margin-top:25px;
color:#9ca3af;
font-size:14px;
}

</style>
</head>

<body>

<div class="container">

<div class="icon">✅</div>

<h1>Registration Successful</h1>

<p>
Your account has been created successfully.<br>
Welcome to Smart Trip Planner.
</p>

<a href="login.jsp" class="btn">
Go To Login
</a>

<div class="footer">
Smart Trip Planner • Travel • Explore • Enjoy
</div>

</div>

</body>
</html>