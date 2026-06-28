<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

    <title>Booking Process</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial;
        }

        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:linear-gradient(to right,#0f2027,#203a43,#2c5364);
        }

        .container{
            width:450px;
            background:white;
            padding:40px;
            border-radius:15px;
            box-shadow:0px 0px 20px rgba(0,0,0,0.4);
            text-align:center;
        }

        .success{
            color:green;
            font-size:30px;
            margin-bottom:15px;
        }

        .failed{
            color:red;
            font-size:28px;
            margin-bottom:15px;
        }

        p{
            font-size:18px;
            color:#555;
            margin-bottom:25px;
        }

        button{
            width:100%;
            padding:14px;
            border:none;
            border-radius:8px;
            background:#0077b6;
            color:white;
            font-size:18px;
            cursor:pointer;
            transition:0.3s;
        }

        button:hover{
            background:#023e8a;
            transform:scale(1.03);
        }

        a{
            text-decoration:none;
        }

    </style>

</head>

<body>

<div class="container">

<%

String username =
session.getAttribute("user").toString();

String place =
request.getParameter("place");

int persons =
Integer.parseInt(
request.getParameter("persons"));

String traveldate =
request.getParameter("traveldate");

double amount =
Double.parseDouble(
request.getParameter("amount"));

double total = persons * amount;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps =
    con.prepareStatement(
    "insert into bookings(username,place,persons,traveldate,totalamount) values(?,?,?,?,?)");

    ps.setString(1,username);

    ps.setString(2,place);

    ps.setInt(3,persons);

    ps.setString(4,traveldate);

    ps.setDouble(5,total);

    int i = ps.executeUpdate();

    if(i>0){

        response.sendRedirect(
        "receipt.jsp?place="+place+
        "&persons="+persons+
        "&traveldate="+traveldate+
        "&total="+total);

    }
    else{

%>

<h2 class="failed">

    Booking Failed

</h2>

<p>

    Unable To Confirm Your Booking

</p>

<a href="homepage.jsp">

<button>

    Back To Homepage

</button>

</a>

<%

    }

}
catch(Exception e){

%>

<h2 class="failed">

    Error Occurred

</h2>

<p>

    <%=e%>

</p>

<a href="homepage.jsp">

<button>

    Back To Homepage

</button>

</a>

<%

}

%>

</div>

</body>
</html>