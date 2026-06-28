<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Secure Payment - Smart Trip Planner</title>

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
    linear-gradient(rgba(0,0,0,0.8),
    rgba(0,0,0,0.8)),
    url('https://images.unsplash.com/photo-1488085061387-422e29b40080?w=1600')
    no-repeat center center/cover;
}

.container{

    width:600px;

    background:rgba(20,20,20,0.90);

    backdrop-filter:blur(12px);

    padding:40px;

    border-radius:25px;

    box-shadow:0 0 30px rgba(0,0,0,0.8);

    color:white;
}

.logo{

    text-align:center;

    font-size:60px;

    margin-bottom:10px;
}

h2{

    text-align:center;

    color:#38bdf8;

    margin-bottom:10px;

    font-size:35px;
}

.subtitle{

    text-align:center;

    color:#cbd5e1;

    margin-bottom:25px;
}

.amount-box{

    background:#111827;

    padding:25px;

    border-radius:15px;

    text-align:center;

    margin-bottom:25px;

    border:1px solid #334155;
}

.amount-title{

    font-size:18px;

    color:#cbd5e1;
}

.amount{

    color:#22c55e;

    font-size:40px;

    font-weight:bold;

    margin-top:10px;
}

.payment-option{

    background:#1e293b;

    padding:18px;

    margin-top:15px;

    border-radius:12px;

    border:1px solid #334155;

    transition:0.3s;

    cursor:pointer;
}

.payment-option:hover{

    border-color:#38bdf8;

    transform:translateX(8px);
}

.payment-option label{

    font-size:18px;

    cursor:pointer;
}

.payment-option input{

    margin-right:10px;
}

button{

    width:100%;

    padding:16px;

    margin-top:25px;

    border:none;

    border-radius:12px;

    background:linear-gradient(
    90deg,
    #2563eb,
    #06b6d4);

    color:white;

    font-size:20px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

button:hover{

    transform:translateY(-3px);
}

.secure{

    text-align:center;

    margin-top:20px;

    color:#94a3b8;

    font-size:14px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">

💳

</div>

<h2>Secure Payment</h2>

<p class="subtitle">

Choose your preferred payment method

</p>

<form action="bookingprocess.jsp" method="post">

<input type="hidden"
name="place"
value="<%=request.getParameter("place")%>">

<input type="hidden"
name="persons"
value="<%=request.getParameter("persons")%>">

<input type="hidden"
name="traveldate"
value="<%=request.getParameter("traveldate")%>">

<input type="hidden"
name="amount"
value="<%=request.getParameter("amount")%>">

<div class="amount-box">

<div class="amount-title">

Total Trip Amount

</div>

<div class="amount">

₹ <%=Double.parseDouble(request.getParameter("amount"))
*
Integer.parseInt(request.getParameter("persons"))%>

</div>

</div>

<div class="payment-option">

<label>

<input type="radio"
name="payment"
value="Card"
required>

💳 Credit / Debit Card

</label>

</div>

<div class="payment-option">

<label>

<input type="radio"
name="payment"
value="GPay">

📱 Google Pay (GPay)

</label>

</div>

<div class="payment-option">

<label>

<input type="radio"
name="payment"
value="PhonePe">

📲 PhonePe

</label>

</div>

<div class="payment-option">

<label>

<input type="radio"
name="payment"
value="Paytm">

💰 Paytm Wallet

</label>

</div>

<div class="payment-option">

<label>

<input type="radio"
name="payment"
value="NetBanking">

🏦 Net Banking

</label>

</div>

<button type="submit">

Pay Securely →

</button>

</form>

<div class="secure">

🔒 Your payment information is protected with secure encryption

</div>

</div>

</body>
</html>