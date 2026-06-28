<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
String action = request.getParameter("action");

if("submit".equals(action)){

    String place = request.getParameter("place");
    String amount = request.getParameter("amount");
    String days = request.getParameter("days");
    String description = request.getParameter("description");

    Connection con = null;
    PreparedStatement ps = null;

    try{

        Class.forName("com.mysql.cj.jdbc.Driver");

        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/tripplanner",
            "root",
            "admin@123"
        );

        String sql = "INSERT INTO trips(place,days,amount,description) VALUES(?,?,?,?)";

        ps = con.prepareStatement(sql);

        ps.setString(1, place);
        ps.setInt(2, Integer.parseInt(days));
        ps.setDouble(3, Double.parseDouble(amount));
        ps.setString(4, description);

        ps.executeUpdate();

        response.sendRedirect("addtrip.jsp?success=1");
        return;

    }catch(Exception e){

        out.println("<h3 style='color:red;text-align:center;'>Error : "
        + e.getMessage() + "</h3>");

    }finally{

        try{
            if(ps!=null) ps.close();
            if(con!=null) con.close();
        }catch(Exception ex){}

    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Add Trip</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
min-height:100vh;
background:linear-gradient(135deg,#0f172a,#1e293b,#0f172a);
display:flex;
justify-content:center;
align-items:center;
}

.box{
width:450px;
background:#111827;
padding:30px;
border-radius:15px;
border:1px solid #374151;
box-shadow:0 0 20px rgba(0,0,0,0.5);
}

h2{
text-align:center;
color:#22c55e;
margin-bottom:20px;
}

input,
textarea{
width:100%;
padding:12px;
margin:10px 0;
border:none;
border-radius:8px;
background:#1f2937;
color:white;
}

input:focus,
textarea:focus{
outline:none;
border:1px solid #22c55e;
}

button{
width:100%;
padding:12px;
border:none;
border-radius:8px;
background:#22c55e;
color:white;
font-size:16px;
font-weight:bold;
cursor:pointer;
}

button:hover{
background:#16a34a;
}

.success{
text-align:center;
color:#22c55e;
margin-bottom:15px;
font-weight:bold;
}

.back{
display:block;
text-align:center;
margin-top:15px;
color:#60a5fa;
text-decoration:none;
}

</style>
</head>

<body>

<div class="box">

<h2>➕ Add New Trip</h2>

<%
String success = request.getParameter("success");

if(success != null){
%>

<div class="success">
Trip Added Successfully ✅
</div>

<%
}
%>

<form method="post" action="addtrip.jsp">

<input type="hidden" name="action" value="submit">

<input type="text"
name="place"
placeholder="Enter Place"
required>

<input type="number"
name="amount"
placeholder="Enter Amount"
required>

<input type="number"
name="days"
placeholder="Enter Number of Days"
required>

<textarea
name="description"
rows="4"
placeholder="Enter Description"
required></textarea>

<button type="submit">
Add Trip
</button>

</form>

<a href="admindashboard.jsp" class="back">
⬅ Back to Dashboard
</a>

</div>

</body>
</html>