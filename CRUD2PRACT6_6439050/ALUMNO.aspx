<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ALUMNO.aspx.cs" Inherits="CRUD2PRACT6_6439050.ALUMNO" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>FORM ALUMNO</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style type="text/css">
        #form1 {
            text-align: center;
        }
        .auto-style1 {
            font-size: x-large;
        }
        .auto-style2 {
            width: 642px;
            font-size: x-large;
        }
        .auto-style3 {
            width: 147px;
            font-size: x-large;
        }
        .auto-style4 {
            width: 590px;
            font-size: x-large;
        }
    </style>
</head>

<body class="bg-light">
<form id="form1" runat="server">
 
    <h1>FORM ALUMNO</h1>

    <br />

    <!--Bootstrap en TextBox-->
    <table class="w-100">
        <tr>
            <td class="auto-style2">Codigo Alumno</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">
       <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
 <asp:Button ID="Button7" runat="server" Height="35px" Text="SEARCH" Width="144px" OnClick="Button7_Click" />
           
         </td>
        </tr>
        <tr>
            <td class="auto-style2">Primer Nombre</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">

 <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>

         </td>
        </tr>
        <tr>
            <td class="auto-style2">Segundo Nombre</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">

 <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>

            </td>
        </tr>
        <tr>
            <td class="auto-style2">Primer Apellido</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">
                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>

         </td>
        </tr>
        <tr>
            <td class="auto-style2">Segundo Apellido</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">
                <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Edad</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">

  <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control"></asp:TextBox>

  </td>
        </tr>
        <tr>
            <td class="auto-style2">Direccion</td>
            <td class="auto-style3">:</td>
            <td class="auto-style4">

  <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control"></asp:TextBox>

          </td>
        </tr>
    </table>
    <!--Bootstrap en botones-->
    <asp:Button ID="Button1" runat="server" Text="NEW" CssClass="btn btn-primary" OnClick="btnNuevo_Click" />
    <asp:Button ID="Button2" runat="server"  Text="SAVE" CssClass="btn btn-success" OnClick="btnGuardar_Click" />
    <asp:Button ID="Button3" runat="server"  Text="UPDATE" CssClass="btn btn-warning" OnClick="btnActualizar_Click" />
    <asp:Button ID="Button4" runat="server"  Text="DELETE" CssClass="btn btn-danger" OnClick="btnEliminar_Click" />
    <asp:Button ID="Button5" runat="server"  Text="SHOW" CssClass="btn btn-info text-white" OnClick="btnMostrar_Click" />
    <asp:Button ID="Button6" runat="server"  Text="MENU" CssClass="btn btn-dark" OnClick="Button6_Click" />
    <asp:Label ID="lblMensaje" runat="server" CssClass="fw-bold text-success"></asp:Label>
    <br />
    <br />

    <center>
        <asp:GridView ID="GridView1" runat="server" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2">
            <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
            <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
            <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#FFF1D4" />
            <SortedAscendingHeaderStyle BackColor="#B95C30" />
            <SortedDescendingCellStyle BackColor="#F1E5CE" />
            <SortedDescendingHeaderStyle BackColor="#93451F" />
</asp:GridView>
    </center>

</form>
</body>
</html>
