<%@ page import="java.sql.*" %>

<%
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

PreparedStatement ps=con.prepareStatement(
"INSERT INTO alumnos(nombres,apellidos,edad,carrera) VALUES(?,?,?,?)"
);

ps.setString(1,nombres);
ps.setString(2,apellidos);
ps.setInt(3,Integer.parseInt(edad));
ps.setString(4,carrera);

ps.executeUpdate();

con.close();

response.sendRedirect("listar.jsp");
%>