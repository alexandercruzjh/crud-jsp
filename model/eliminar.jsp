<%@ page import="java.sql.*" %>

<%
int id=Integer.parseInt(request.getParameter("id"));

String url="jdbc:mysql://localhost:3306/colegio";
String user="root";
String password="";

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=
DriverManager.getConnection(url,user,password);

PreparedStatement ps=
con.prepareStatement(
"DELETE FROM alumnos WHERE id=?"
);

ps.setInt(1,id);

ps.executeUpdate();

con.close();

response.sendRedirect("listar.jsp");
%>