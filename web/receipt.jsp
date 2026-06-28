<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.time.LocalDate"%>

<!DOCTYPE html>
<html>
<head>

<title>Booking Confirmation - Smart Trip Planner</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{

    min-height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    background:
    linear-gradient(rgba(0,0,0,0.85),
    rgba(0,0,0,0.85)),
    url('https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=1600')
    no-repeat center center/cover;
}

.ticket{

    width:700px;

    background:rgba(20,20,20,0.92);

    backdrop-filter:blur(12px);

    border-radius:25px;

    padding:40px;

    box-shadow:0 0 30px rgba(0,0,0,0.8);

    color:white;
}

.logo{

    text-align:center;

    font-size:60px;

    margin-bottom:10px;
}

h1{

    text-align:center;

    color:#38bdf8;

    margin-bottom:10px;

    font-size:38px;
}

.subtitle{

    text-align:center;

    color:#cbd5e1;

    margin-bottom:30px;
}

.line{

    display:flex;

    justify-content:space-between;

    padding:15px;

    margin-top:10px;

    background:#1e293b;

    border-radius:12px;

    font-size:18px;
}

.label{

    color:#cbd5e1;
}

.value{

    color:white;

    font-weight:bold;
}

.total-box{

    margin-top:25px;

    text-align:center;

    background:#111827;

    padding:20px;

    border-radius:15px;
}

.total{

    font-size:38px;

    color:#22c55e;

    font-weight:bold;
}

.success{

    margin-top:25px;

    text-align:center;

    color:#22c55e;

    font-size:24px;

    font-weight:bold;
}

.note{

    margin-top:15px;

    text-align:center;

    color:#cbd5e1;

    line-height:1.6;
}

button{

    width:100%;

    padding:16px;

    margin-top:30px;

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

button:hover{

    transform:translateY(-3px);
}

a{
    text-decoration:none;
}

.footer{

    margin-top:20px;

    text-align:center;

    color:#94a3b8;

    font-size:14px;
}

</style>

</head>

<body>

<%

LocalDate bookingDate = LocalDate.now();

%>

<div class="ticket">

<div class="logo">

✈

</div>

<h1>Booking Confirmed</h1>

<p class="subtitle">

Your Dream Trip Has Been Successfully Reserved

</p>

<div class="line">

<span class="label">Customer Name</span>

<span class="value">
<%=session.getAttribute("user")%>
</span>

</div>

<div class="line">

<span class="label">Destination</span>

<span class="value">
<%=request.getParameter("place")%>
</span>

</div>

<div class="line">

<span class="label">Travelers</span>

<span class="value">
<%=request.getParameter("persons")%>
</span>

</div>

<div class="line">

<span class="label">Travel Date</span>

<span class="value">
<%=request.getParameter("traveldate")%>
</span>

</div>

<div class="line">

<span class="label">Booking Date</span>

<span class="value">
<%=bookingDate%>
</span>

</div>

<div class="line">

<span class="label">Payment Status</span>

<span class="value">
SUCCESS
</span>

</div>

<div class="total-box">

<h3>Total Amount Paid</h3>

<div class="total">

₹ <%=request.getParameter("total")%>

</div>

</div>

<div class="success">

✔ Trip Booking Successful

</div>

<div class="note">

Thank you for choosing Smart Trip Planner.<br>

Please keep this receipt for future reference.

</div>

<a href="homepage.jsp">

<button>

🏠 Back To Homepage

</button>

</a>

<div class="footer">

© 2026 Smart Trip Planner Booking System

</div>

</div>

</body>
</html>