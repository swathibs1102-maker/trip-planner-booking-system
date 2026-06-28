<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Admin Login</title>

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
        }

        h2{
            text-align:center;
            margin-bottom:30px;
            color:#141e30;
            font-size:32px;
        }

        .input-box{
            margin-top:20px;
        }

        .input-box input{
            width:100%;
            padding:14px;
            border:1px solid #ccc;
            border-radius:8px;
            outline:none;
            font-size:16px;
        }

        .input-box input:focus{
            border-color:#0077b6;
            box-shadow:0px 0px 8px #0077b6;
        }

        button{
            width:100%;
            padding:14px;
            margin-top:25px;
            border:none;
            border-radius:8px;
            background:#141e30;
            color:white;
            font-size:18px;
            cursor:pointer;
            transition:0.3s;
        }

        button:hover{
            background:#243b55;
            transform:scale(1.03);
        }

        .back{
            text-align:center;
            margin-top:20px;
        }

        .back a{
            text-decoration:none;
            color:#0077b6;
            font-weight:bold;
        }

    </style>

</head>

<body>

<div class="container">

    <h2>Admin Login</h2>

    <form action="adminprocess.jsp" method="post">

        <div class="input-box">

            <input type="text"
                   name="username"
                   placeholder="Enter Admin Username"
                   required>

        </div>

        <div class="input-box">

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

        <a href="index.jsp">

            Back To Home

        </a>

    </div>

</div>

</body>
</html>