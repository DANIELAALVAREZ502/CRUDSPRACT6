<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MATERIA.aspx.cs" Inherits="CRUD2PRACT6_6439050.MATERIA" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>FORM MATERIA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style type="text/css">
        .auto-style1 {
            width: 92%;
            margin-left: 123px;
        }
        .auto-style2 {
            width: 811px;
            font-size: x-large;
        }
        .auto-style3 {
            font-size: x-large;
        }
        .auto-style4 {
            font-size: large;
        }
        .auto-style5 {
            font-size: x-large;
            width: 59px;
        }
    </style>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
         
        <div>
            <center>  
                <h1>FORM MATERIA</h1>

                <br />
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style2">CodigoMateria</td>
                        <td class="auto-style5">:</td>
                        <td>

                        <!--Bootstrap en TextBox-->
                            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:Button ID="Button7" runat="server" CssClass="btn btn-secondary" Text="SEARCH" OnClick="BtnBuscar_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">NombreMateria</td>
                        <td class="auto-style5">:</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">UV</td>
                        <td class="auto-style5">:</td>
                        <td>
                            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Prerequisitos</td>
                        <td class="auto-style5">:</td>
                        <td>
                            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                </table>

                <!--Bootstrap en botones-->
                <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary" Text="NEW" OnClick="BtnNuevo_Click" />
                <asp:Button ID="Button2" runat="server" CssClass="btn btn-success" Text="SAVE" OnClick="BtnGuardar_Click" />
                <asp:Button ID="Button3" runat="server" CssClass="btn btn-warning" Text="UPDATE" OnClick="BtnModificar_Click" />
                <asp:Button ID="Button4" runat="server" CssClass="btn btn-danger" Text="DELETE" OnClick="BtnEliminar_Click" />
                <asp:Button ID="Button5" runat="server" CssClass="btn btn-info text-white" Text="SHOW" OnClick="BtnMostrar_Click" />
                <asp:Button ID="Button6" runat="server" CssClass="btn btn-dark" Text="MENU" OnClick="BtnMenu_Click" />
                <asp:Label ID="lblMensaje" runat="server" CssClass="fw-bold text-success"></asp:Label>
                
                <br />
                <br />
                <br />
                <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None">
                    <AlternatingRowStyle BackColor="White" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#E3EAEB" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <SortedAscendingCellStyle BackColor="#F8FAFA" />
                    <SortedAscendingHeaderStyle BackColor="#246B61" />
                    <SortedDescendingCellStyle BackColor="#D4DFE1" />
                    <SortedDescendingHeaderStyle BackColor="#15524A" />
                </asp:GridView>
                <br />
                <br />
            </center>
        </div>
    </form>
</body>
</html>
