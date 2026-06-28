<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Contact Us - Smart Trip Planner</title>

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

    height:350px;

    background:
    linear-gradient(rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)),
    url('https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=1600');

    background-size:cover;
    background-position:center;

    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;

    text-align:center;
}

.hero h1{

    font-size:65px;

    color:#38bdf8;

    margin-bottom:15px;
}

.hero p{

    font-size:22px;

    color:#e2e8f0;
}

.container{

    width:90%;

    max-width:1200px;

    margin:50px auto;
}

.contact-section{

    display:flex;

    flex-wrap:wrap;

    gap:30px;
}

.info-card,
.form-card{

    flex:1;

    min-width:400px;

    background:#1e293b;

    padding:35px;

    border-radius:20px;

    box-shadow:0 10px 25px rgba(0,0,0,0.4);
}

.info-card h2,
.form-card h2{

    color:#38bdf8;

    margin-bottom:25px;
}

.info{

    background:#334155;

    padding:18px;

    border-radius:12px;

    margin-bottom:15px;
}

.info h3{

    color:#38bdf8;

    margin-bottom:8px;
}

.info p{

    color:#e2e8f0;

    line-height:1.7;
}

.input-box{

    margin-bottom:18px;
}

.input-box input,
.input-box textarea,
.input-box select{

    width:100%;

    padding:14px;

    border:none;

    border-radius:10px;

    background:#334155;

    color:white;

    font-size:16px;

    outline:none;
}

.input-box textarea{

    height:140px;

    resize:none;
}

.btn{

    width:100%;

    padding:15px;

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
}

.btn:hover{

    transform:translateY(-3px);
}

.success{

    display:none;

    background:#14532d;

    color:#bbf7d0;

    padding:15px;

    border-radius:10px;

    text-align:center;

    margin-bottom:20px;
}

.stats{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(220px,1fr));

    gap:20px;

    margin-top:40px;
}

.stat-box{

    background:#1e293b;

    padding:25px;

    border-radius:15px;

    text-align:center;

    box-shadow:0 5px 15px rgba(0,0,0,0.4);
}

.stat-box h3{

    color:#38bdf8;

    margin-bottom:10px;
}

.stat-box p{

    color:#cbd5e1;
}

.social{

    text-align:center;

    margin-top:40px;
}

.social h2{

    color:#38bdf8;

    margin-bottom:15px;
}

.social p{

    font-size:24px;
}

.home-btn{

    text-align:center;

    margin-top:40px;
}

.back-btn{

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
}

a{
    text-decoration:none;
}

.footer{

    margin-top:50px;

    background:#111827;

    color:#94a3b8;

    text-align:center;

    padding:25px;
}

</style>

</head>

<body>

<div class="hero">

<h1>📞 Contact Us</h1>

<p>
We're Here To Help You Plan Your Perfect Journey
</p>

</div>

<div class="container">

<div class="contact-section">

<div class="info-card">

<h2>Get In Touch</h2>

<div class="info">
<h3>📞 Customer Support</h3>
<p>+91 9876543210</p>
</div>

<div class="info">
<h3>📧 Email Address</h3>
<p>support@smarttripplanner.com</p>
</div>

<div class="info">
<h3>📍 Office Address</h3>
<p>
Smart Trip Planner Pvt Ltd<br>
T Nagar, Chennai<br>
Tamil Nadu - 600017
</p>
</div>

<div class="info">
<h3>🕒 Working Hours</h3>
<p>
Monday - Saturday<br>
9:00 AM - 6:00 PM
</p>
</div>

</div>

<div class="form-card">

<h2>Send A Message</h2>

<form onsubmit="return showMessage();">

<div id="successMsg" class="success">

✅ Your message has been sent successfully.<br>
Our team will contact you soon.

</div>

<div class="input-box">
<input type="text"
placeholder="Your Name"
required>
</div>

<div class="input-box">
<input type="email"
placeholder="Your Email"
required>
</div>

<div class="input-box">

<select required>

<option value="">
Select Your Query
</option>

<option>Trip Booking Enquiry</option>
<option>Payment Issue</option>
<option>Booking Cancellation</option>
<option>Package Information</option>
<option>Travel Date Change</option>
<option>Hotel & Accommodation</option>
<option>Refund Request</option>
<option>Other Query</option>

</select>

</div>

<div class="input-box">

<textarea
placeholder="Write Your Message..."
required></textarea>

</div>

<button class="btn" type="submit">

Send Message

</button>

</form>

</div>

</div>

<div class="stats">

<div class="stat-box">
<h3>✈ Flight Booking</h3>
<p>Domestic & International Flights</p>
</div>

<!--<div class="stat-box">
<h3>🏨 Hotel Booking</h3>
<p>Premium Accommodation</p>
</div>-->

<div class="stat-box">
<h3>🚌 Transportation</h3>
<p>Safe Travel Services</p>
</div>

<div class="stat-box">
<h3>🎫 Tour Packages</h3>
<p>Customized Travel Plans</p>
</div>

</div>

<div class="social">

<h2>Follow Us</h2>

<p>
📘 Facebook &nbsp;&nbsp;
📷 Instagram &nbsp;&nbsp;
🐦 Twitter &nbsp;&nbsp;
▶ YouTube
</p>

</div>

<div class="home-btn">

<a href="homepage.jsp">

<button class="back-btn">

🏠 Back To Homepage

</button>

</a>

</div>

</div>

<div class="footer">

© 2026 Smart Trip Planner Booking System

</div>

<script>

function showMessage(){

document.getElementById("successMsg").style.display="block";

return false;

}

</script>

</body>
</html>