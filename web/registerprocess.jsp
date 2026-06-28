<%@page import="java.sql.*"%>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");
String phone = request.getParameter("phone");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/tripplanner",
    "root",
    "admin@123");

    PreparedStatement ps = con.prepareStatement(
    "INSERT INTO users1(name,email,password,phone) VALUES(?,?,?,?)");

    ps.setString(1,name);
    ps.setString(2,email);
    ps.setString(3,password);
    ps.setString(4,phone);

    int i = ps.executeUpdate();

    if(i > 0){

        response.sendRedirect("registrationsuccess.jsp");

    }else{

        out.println("Registration Failed");

    }

    con.close();

}catch(Exception e){

    out.println("Error : " + e.getMessage());

}
%>