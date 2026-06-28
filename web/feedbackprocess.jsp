<%@page import="java.sql.*"%>

<%

String name=request.getParameter("name");
String email=request.getParameter("email");
String rating=request.getParameter("rating");
String message=request.getParameter("message");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/tripplanner",
"root",
"admin@123");

PreparedStatement ps=con.prepareStatement(
"insert into feedbacks(name,email,rating,message) values(?,?,?,?)");

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,rating);
ps.setString(4,message);

ps.executeUpdate();

response.sendRedirect("feedbacksuccess.jsp");

}
catch(Exception e){
out.println(e);
}

%>