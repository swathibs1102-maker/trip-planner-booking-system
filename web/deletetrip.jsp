<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

    <title>Delete Trip</title>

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
            background:linear-gradient(to right,#141e30,#243b55);
        }

        .container{
            width:450px;
            background:white;
            padding:40px;
            border-radius:15px;
            box-shadow:0px 0px 20px rgba(0,0,0,0.4);
            text-align:center;
        }

        h2{
            margin-bottom:20px;
            color:red;
            font-size:30px;
        }

        p{
            margin-bottom:25px;
            color:#555;
            font-size:18px;
        }

        button{
            width:100%;
            padding:14px;
            border:none;
            border-radius:8px;
            background:#141e30;
            color:white;
            font-size:18px;
            cursor:pointer;
        }

        button:hover{
            background:#243b55;
        }

        a{
            text-decoration:none;
        }

    </style>

</head>

<body>

<div class="container">

<%

int id=Integer.parseInt(
request.getParameter("id"));

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps=con.prepareStatement(
    "delete from trips where tripid=?");

    ps.setInt(1,id);

    int i=ps.executeUpdate();

    if(i>0){

%>

<h2>

    Trip Deleted Successfully

</h2>

<p>

    Selected package removed successfully.

</p>

<a href="adminhome.jsp">

<button>

    Back To Dashboard

</button>

</a>

<%

    }
    else{

%>

<h2>

    Failed To Delete Trip

</h2>

<a href="adminhome.jsp">

<button>

    Try Again

</button>

</a>

<%

    }

}
catch(Exception e){

%>

<h2>

    Error Occurred

</h2>

<p>

    <%=e%>

</p>

<%

}

%>

</div>

</body>
</html>