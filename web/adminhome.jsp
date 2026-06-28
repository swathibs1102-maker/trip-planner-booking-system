<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Administrator Login</title>

<style>

/* RESET */
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

/* DARK BACKGROUND */
body{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:linear-gradient(135deg,#000000,#111827,#0f172a);
}

/* LOGIN BOX */
.container{
width:450px;
background:#111827;
padding:40px;
border-radius:20px;
box-shadow:0 10px 30px rgba(0,0,0,0.8);
border:1px solid #1f2937;
}

/* ICON */
.logo{
text-align:center;
font-size:55px;
margin-bottom:10px;
}

/* TITLE */
h2{
text-align:center;
color:#22c55e;
margin-bottom:10px;
}

/* SUBTITLE */
.subtitle{
text-align:center;
color:#9ca3af;
margin-bottom:25px;
}

/* INPUT SECTION */
.input-box{
margin-top:18px;
}

.input-box label{
display:block;
font-weight:bold;
margin-bottom:8px;
color:#e5e7eb;
}

.input-box input{
width:100%;
padding:14px;
border:1px solid #374151;
border-radius:10px;
font-size:16px;
outline:none;
background:#0f172a;
color:white;
transition:0.3s;
}

.input-box input:focus{
border-color:#22c55e;
box-shadow:0 0 10px rgba(34,197,94,0.4);
}

/* BUTTON */
button{
width:100%;
padding:14px;
margin-top:25px;
border:none;
border-radius:10px;
background:#22c55e;
color:black;
font-size:18px;
font-weight:bold;
cursor:pointer;
transition:0.3s;
}

button:hover{
background:#16a34a;
transform:scale(1.02);
}

/* BACK LINK */
.back{
text-align:center;
margin-top:20px;
}

.back a{
text-decoration:none;
color:#60a5fa;
font-weight:bold;
}

.back a:hover{
text-decoration:underline;
}

/* FOOTER */
.footer{
text-align:center;
margin-top:20px;
color:#6b7280;
font-size:13px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">
👨‍💼
</div>

<h2>Administrator Login</h2>

<p class="subtitle">
Authorized Access Only
</p>

<form action="adminprocess.jsp" method="post">

<div class="input-box">

<label>Admin Username</label>

<input type="text"
name="username"
placeholder="Enter Admin Username"
required>

</div>

<div class="input-box">

<label>Password</label>

<input type="password"
name="password"
placeholder="Enter Password"
required>

</div>

<button type="submit">
Login
</button>

</form>

<div class="back">
<a href="index.jsp">← Back to Home</a>
</div>

<div class="footer">
Trip Planner Admin Panel
</div>

</div>

</body>
</html>