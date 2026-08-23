<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>ABC University - Programmes</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="header">
    <h1>ABC UNIVERSITY</h1>
</div>

<div class="menu">
    <a href="index.html">Home</a>
    <a href="programme.jsp">Programme</a>
    <a href="query.html">Query</a>
</div>

<div class="content">

<h2>Available Programmes</h2>

<table>

<tr>
    <th>Code</th>
    <th>Title</th>
    <th>Duration</th>
    <th>Eligibility</th>
</tr>

<%
try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/university",
        "root",
        "Chayan00@"
    );

    Statement stmt = con.createStatement();

    ResultSet rs = stmt.executeQuery(
        "SELECT * FROM programme"
    );

    while (rs.next()) {
%>

<tr>
    <td><%= rs.getString("code") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("duration") %></td>
    <td><%= rs.getString("eligibility") %></td>
</tr>

<%
    }

    rs.close();
    stmt.close();
    con.close();

} catch (Exception e) {
%>

<tr>
    <td colspan="4">
        Error: <%= e.getMessage() %>
    </td>
</tr>

<%
}
%>

</table>

</div>

<div class="footer">
    ABC University &copy; 2026
</div>

</body>
</html>