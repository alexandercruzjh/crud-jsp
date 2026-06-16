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
"SELECT * FROM alumnos WHERE id=?"
);

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

rs.next();
%>

<html>
<head>
<title>Editar Alumno</title>
</head>
<body>

<h2>Editar Alumno</h2>

<form action="../model/actualizar.jsp" method="post">

<input type="hidden"
       name="id"
       value="<%=rs.getInt("id")%>">

Nombres:
<input type="text"
       name="nombres"
       value="<%=rs.getString("nombres")%>">

<br><br>

Apellidos:
<input type="text"
       name="apellidos"
       value="<%=rs.getString("apellidos")%>">

<br><br>

Edad:
<input type="number"
       name="edad"
       value="<%=rs.getInt("edad")%>">

<br><br>

Carrera:
<input type="text"
       name="carrera"
       value="<%=rs.getString("carrera")%>">

<br><br>

<input type="submit" value="Actualizar">

</form>

</body>
</html>