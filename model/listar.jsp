<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Lista de Alumnos</title>
</head>
<body>

<h2>Lista de Alumnos</h2>

<a href="../pages/agregar.jsp">Nuevo Alumno</a>

<br><br>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nombres</th>
    <th>Apellidos</th>
    <th>Edad</th>
    <th>Carrera</th>
    <th>Acciones</th>
</tr>

<%
String url="jdbc:mysql://localhost:3306/colegio";
String user="root";
String password="";

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(url,user,password);

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("SELECT * FROM alumnos");

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("nombres") %></td>
    <td><%= rs.getString("apellidos") %></td>
    <td><%= rs.getInt("edad") %></td>
    <td><%= rs.getString("carrera") %></td>

    <td>
        <a href="../pages/editar.jsp?id=<%=rs.getInt("id")%>">Editar</a>

        <a href="../model/eliminar.jsp?id=<%=rs.getInt("id")%>">
           Eliminar
        </a>
    </td>
</tr>

<%
}
con.close();
%>

</table>

</body>
</html>