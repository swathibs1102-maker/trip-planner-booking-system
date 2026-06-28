<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Login Status - Trip Planner</title>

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
    url('https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=1600')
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

    text-align:center;

    color:white;
}

.icon{

    font-size:70px;

    margin-bottom:15px;
}

.success{

    color:#00e676;

    font-size:36px;

    margin-bottom:15px;
}

.failed{

    color:#ff5252;

    font-size:34px;

    margin-bottom:15px;
}

.message{

    font-size:18px;

    color:#d0d0d0;

    margin-bottom:30px;

    line-height:1.6;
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

a{
    text-decoration:none;
}

.footer{

    margin-top:25px;

    color:#888;

    font-size:13px;
}

</style>

</head>

<body>

<div class="container">

<%

String email=request.getParameter("email");
String password=request.getParameter("password");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps=con.prepareStatement(
    "select * from users1 where email=? and password=?");

    ps.setString(1,email);
    ps.setString(2,password);

    ResultSet rs=ps.executeQuery();

    if(rs.next()){

        session.setAttribute("user",rs.getString("name"));

%>

<div class="icon">✅</div>

<h2 class="success">
Login Successful
</h2>

<p class="message">
Welcome Back,<br>
<b><%=rs.getString("name")%></b><br><br>
Your account has been verified successfully.
</p>

<a href="homepage.jsp">

<button>
Go To Homepage
</button>

</a>

<%

    }else{

%>

<div class="icon">❌</div>

<h2 class="failed">
Login Failed
</h2>

<p class="message">
Invalid Email Address or Password.<br>
Please try again.
</p>

<a href="login.jsp">

<button>
Try Again
</button>

</a>

<%

    }

}catch(Exception e){

%>

<div class="icon">⚠️</div>

<h2 class="failed">
System Error
</h2>

<p class="message">
<%=e.getMessage()%>
</p>

<a href="login.jsp">

<button>
Back To Login
</button>

</a>

<%

}

%>

<div class="footer">
© 2026 Smart Trip Planner System
</div>

</div>

</body>
</html>