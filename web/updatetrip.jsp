<%@page import="java.sql.*"%>

<%
String tripid = request.getParameter("tripid");
String place = request.getParameter("place");
String days = request.getParameter("days");
String amount = request.getParameter("amount");
String description = request.getParameter("description");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/tripplanner",
"root",
"admin@123"
);

PreparedStatement ps =
con.prepareStatement(
"update trips set place=?,days=?,amount=?,description=? where tripid=?"
);

ps.setString(1,place);
ps.setString(2,days);
ps.setString(3,amount);
ps.setString(4,description);
ps.setString(5,tripid);

int i = ps.executeUpdate();

if(i>0){
response.sendRedirect("viewtrips.jsp");
}
else{
out.println("Update Failed");
}

con.close();

}catch(Exception e){
out.println(e);
}
%>