<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CRUD1.aspx.cs" Inherits="CRUD1PRACT6_6439050.CRUD1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>CRUD1 PRACTICA6</title>

<!--Bootstrap para mejorar la pagina con diseño mejorado-->  
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body>
<form id="form1" runat="server">

<!-- ScriptManager necesario para el funcionamiento de validaciones ASP.NET -->
<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <!--Contenedor para centrar y organizar el contenido-->
<div class="container mt-4">
    <!--Titulo centrado con Bootstrap-->
<h2 class="text-center mb-4">CRUD DE EMPLEADOS</h2>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
SelectCommand="SELECT * FROM Empleados"
InsertCommand="INSERT INTO Empleados (Nombre, Cargo, Sueldo) VALUES (@Nombre, @Cargo, @Sueldo)"
UpdateCommand="UPDATE Empleados SET Nombre=@Nombre, Cargo=@Cargo, Sueldo=@Sueldo WHERE Id=@Id"
DeleteCommand="DELETE FROM Empleados WHERE Id=@Id">

<InsertParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="Cargo" Type="String" />
<asp:Parameter Name="Sueldo" Type="Decimal" />
</InsertParameters>

<UpdateParameters>
<asp:Parameter Name="Nombre" Type="String" />
<asp:Parameter Name="Cargo" Type="String" />
<asp:Parameter Name="Sueldo" Type="Decimal" />
<asp:Parameter Name="Id" Type="Int32" />
</UpdateParameters>

<DeleteParameters>
<asp:Parameter Name="Id" Type="Int32" />
</DeleteParameters>

</asp:SqlDataSource>

<asp:ListView ID="ListView1" runat="server"
DataSourceID="SqlDataSource1"
DataKeyNames="Id"
InsertItemPosition="LastItem">

<LayoutTemplate>
    <!--Tabla con estilo-->
<table class="table table-bordered table-striped table-hover">
    <!--Encabezado oscuro de la tabla-->
<thead class="table-dark">
<tr>
<th>Nombre</th>
<th>Cargo</th>
<th>Sueldo</th>
<th>Acciones</th>
</tr>
</thead>
<tbody>
<tr runat="server" id="itemPlaceholder"></tr>
</tbody>
</table>
</LayoutTemplate>

<ItemTemplate>
<tr>
<td><%# Eval("Nombre") %></td>
<td><%# Eval("Cargo") %></td>
<td><%# Eval("Sueldo") %></td>
<td>
<asp:Button ID="btnEditar" runat="server"
CommandName="Edit"
Text="Editar"
CssClass="btn btn-warning btn-sm"
CausesValidation="false" />

<asp:Button ID="btnEliminar" runat="server"
CommandName="Delete"
Text="Eliminar"
CssClass="btn btn-danger btn-sm"
CausesValidation="false"
OnClientClick="return confirm('¿Desea eliminar este empleado?');" />
</td>
</tr>
</ItemTemplate>

<EditItemTemplate>
<tr>
<td>
<asp:TextBox ID="txtNombre" runat="server"
Text='<%# Bind("Nombre") %>'
CssClass="form-control" />
</td>

<td>
<asp:TextBox ID="txtCargo" runat="server"
Text='<%# Bind("Cargo") %>'
CssClass="form-control" />
</td>

<td>
<asp:TextBox ID="txtSueldo" runat="server"
Text='<%# Bind("Sueldo") %>'
CssClass="form-control" />
</td>

<td>
<asp:Button ID="btnActualizar" runat="server"
CommandName="Update"
Text="Actualizar"
CssClass="btn btn-success btn-sm" />

<asp:Button ID="btnCancelar" runat="server"
CommandName="Cancel"
Text="Cancelar"
CssClass="btn btn-secondary btn-sm"
CausesValidation="false" />

</td>
</tr>
</EditItemTemplate>

<InsertItemTemplate>
<tr>

<td>
<asp:TextBox ID="txtNombreInsert" runat="server"
Text='<%# Bind("Nombre") %>'
CssClass="form-control" />

<asp:RequiredFieldValidator
ID="rfvNombre"
runat="server"
ControlToValidate="txtNombreInsert"
ErrorMessage="Ingrese el nombre"
ForeColor="Red"
Display="Dynamic"
ValidationGroup="Insertar" />
</td>

<td>
<asp:TextBox ID="txtCargoInsert" runat="server"
Text='<%# Bind("Cargo") %>'
CssClass="form-control" />

<asp:RequiredFieldValidator
ID="rfvCargo"
runat="server"
ControlToValidate="txtCargoInsert"
ErrorMessage="Ingrese el cargo"
ForeColor="Red"
Display="Dynamic"
ValidationGroup="Insertar" />
</td>

<td>
<asp:TextBox ID="txtSueldoInsert" runat="server"
Text='<%# Bind("Sueldo") %>'
CssClass="form-control" />

<asp:RequiredFieldValidator
ID="rfvSueldo"
runat="server"
ControlToValidate="txtSueldoInsert"
ErrorMessage="Ingrese el sueldo"
ForeColor="Red"
Display="Dynamic"
ValidationGroup="Insertar" />

<asp:RegularExpressionValidator
ID="revSueldo"
runat="server"
ControlToValidate="txtSueldoInsert"
ValidationExpression="^\d+(\.\d{1,2})?$"
ErrorMessage="Ingrese un sueldo válido"
ForeColor="Red"
Display="Dynamic"
ValidationGroup="Insertar" />
</td>

<td>
<asp:Button ID="btnInsertar" runat="server"
CommandName="Insert"
Text="Insertar"
CssClass="btn btn-primary btn-sm"
ValidationGroup="Insertar" />

<asp:Button ID="btnCancelarInsert" runat="server"
CommandName="Cancel"
Text="Cancelar"
CssClass="btn btn-secondary btn-sm"
CausesValidation="false" />
</td>

</tr>
</InsertItemTemplate>

</asp:ListView>

</div>

</form>
</body>
</html>