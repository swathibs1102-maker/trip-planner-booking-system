<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Logout</title>

</head>

<body>

<%

session.invalidate();

response.sendRedirect("index.jsp");

%>

</body>
</html>