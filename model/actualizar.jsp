<%@ page import="java.sql.*" %>

<%
int id=Integer.parseInt(request.getParameter("id"));

String nombres=request.getParameter("nombres");
String apellidos=request.getParameter("apellidos");
String edad=request.getParameter("edad");
String carrera=request.getParameter("carrera");

String url="jdbc:mysql://localhost:3306/colegio";
String user="root";
String password="";

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=
DriverManager.getConnection(url,user,password);

PreparedStatement ps=
con.prepareStatement(
"UPDATE alumnos SET nombres=?, apellidos=?, edad=?, carrera=? WHERE id=?"
);

ps.setString(1,nombres);
ps.setString(2,apellidos);
ps.setInt(3,Integer.parseInt(edad));
ps.setString(4,carrera);
ps.setInt(5,id);

ps.executeUpdate();

con.close();

response.sendRedirect("listar.jsp");
%>