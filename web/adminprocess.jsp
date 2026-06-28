<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

    <title>Admin Process</title>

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
            width:420px;
            background:white;
            padding:40px;
            border-radius:15px;
            box-shadow:0px 0px 20px rgba(0,0,0,0.4);
            text-align:center;
        }

        .success{
            color:green;
            margin-bottom:20px;
            font-size:30px;
        }

        .failed{
            color:red;
            margin-bottom:20px;
            font-size:28px;
        }

        p{
            margin-bottom:25px;
            color:#555;
            font-size:17px;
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

String username=request.getParameter("username");

String password=request.getParameter("password");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps=con.prepareStatement(
    "select * from admin where username=? and password=?");

    ps.setString(1,username);

    ps.setString(2,password);

    ResultSet rs=ps.executeQuery();

    if(rs.next()){

        session.setAttribute("admin",username);

%>

<h2 class="success">

    Admin Login Successful

</h2>

<p>

    Welcome Admin

</p>

<a href="admindashboard.jsp">

<button>

    Go To Dashboard

</button>

</a>

<%

    }
    else{

%>

<h2 class="failed">

    Invalid Login

</h2>

<p>

    Incorrect Username or Password

</p>

<a href="admin.jsp">

<button>

    Try Again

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

<%

}

%>

</div>

</body>
</html>