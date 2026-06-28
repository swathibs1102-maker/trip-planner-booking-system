<%@page import="java.sql.*"%>

<%

String place=request.getParameter("place");
String days=request.getParameter("days");
String amount=request.getParameter("amount");
String description=request.getParameter("description");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/tripplanner",
"root",
"admin@123");

PreparedStatement ps=con.prepareStatement(
"insert into trips(place,days,amount,description) values(?,?,?,?)");

ps.setString(1,place);
ps.setInt(2,Integer.parseInt(days));
ps.setDouble(3,Double.parseDouble(amount));
ps.setString(4,description);

ps.executeUpdate();

response.sendRedirect("viewtrips.jsp");

}
catch(Exception e){
out.println(e);
}

%>