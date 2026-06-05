<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MENUPRINCIPAL.aspx.cs" Inherits="CRUD2PRACT6_6439050.MENUPRINCIPAL" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>

<title>MENÚ PRINCIPAL</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body>
<form id="form1" runat="server">

<div class="container mt-5">
<div class="row justify-content-center">
<div class="col-md-6">
<div class="card shadow">
<div class="card-header bg-primary text-white text-center">
<h2>SISTEMA ESTUDIANTIL</h2>
</div>

<div class="card-body text-center">
<!-- Botón Alumno -->
<asp:Button
ID="btnAlumno"
runat="server"
Text="ALUMNOS"
PostBackUrl="~/ALUMNO.aspx"
CssClass="btn btn-primary btn-lg w-100 mb-3" Width="1548px" />

<!-- Botón Materia -->
<asp:Button
ID="btnMateria"
runat="server"
Text="MATERIAS"
PostBackUrl="~/MATERIA.aspx"
CssClass="btn btn-success btn-lg w-100" />

</div>

</div>
</div>
</div>
</div>
</form>
</body>
</html>