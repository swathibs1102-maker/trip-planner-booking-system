<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Book Your Trip - Smart Trip Planner</title>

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
    linear-gradient(rgba(0,0,0,0.75),
    rgba(0,0,0,0.75)),
    url('https://images.unsplash.com/photo-1503220317375-aaad61436b1b?w=1600')
    no-repeat center center/cover;
}

.container{

    width:550px;

    background:rgba(20,20,20,0.85);

    backdrop-filter:blur(12px);

    border-radius:25px;

    padding:40px;

    box-shadow:0 0 30px rgba(0,0,0,0.7);

    color:white;
}

.logo{

    text-align:center;

    font-size:60px;

    margin-bottom:10px;
}

h2{

    text-align:center;

    margin-bottom:10px;

    color:#38bdf8;

    font-size:35px;
}

.subtitle{

    text-align:center;

    color:#cbd5e1;

    margin-bottom:25px;
}

.trip-info{

    background:#111827;

    padding:20px;

    border-radius:15px;

    margin-bottom:25px;

    text-align:center;

    border:1px solid #334155;
}

.trip-info h3{

    color:#38bdf8;

    margin-bottom:10px;
}

.trip-info p{

    font-size:18px;

    margin-top:8px;
}

.price{

    color:#22c55e;

    font-size:28px;

    font-weight:bold;
}

label{

    display:block;

    margin-top:15px;

    margin-bottom:8px;

    font-weight:bold;

    color:#e2e8f0;
}

input{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    background:#1e293b;

    color:white;

    font-size:16px;

    outline:none;
}

input:focus{

    border:1px solid #38bdf8;
}

button{

    width:100%;

    padding:15px;

    margin-top:25px;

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

.back-btn{

    background:#374151;

    margin-top:12px;
}

.back-btn:hover{

    background:#4b5563;
}

a{
    text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">

✈

</div>

<h2>Book Your Dream Trip</h2>

<p class="subtitle">

Complete your travel booking in just a few steps

</p>

<div class="trip-info">

<h3>

🌍 Destination

</h3>

<p>

<%=request.getParameter("place")%>

</p>

<br>

<h3>

💰 Package Price

</h3>

<p class="price">

₹ <%=request.getParameter("amount")%>

</p>

</div>

<form action="payment.jsp" method="post">

<label>Destination</label>

<input
type="text"
name="place"
value="<%=request.getParameter("place")%>"
readonly>

<label>Number of Travelers</label>

<input
type="number"
name="persons"
min="1"
placeholder="Enter Number Of Persons"
required>

<label>Travel Date</label>

<input
type="date"
name="traveldate"
required>

<input
type="hidden"
name="amount"
value="<%=request.getParameter("amount")%>">

<button type="submit">

Continue To Payment →

</button>

</form>

<a href="homepage.jsp">

<button class="back-btn">

← Back To Homepage

</button>

</a>

</div>

</body>
</html>