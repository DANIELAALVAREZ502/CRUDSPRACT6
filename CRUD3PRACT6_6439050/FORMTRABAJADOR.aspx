<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FORMTRABAJADOR.aspx.cs" Inherits="CRUD3PRACT6_6439050.FORMTRABAJADOR" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            font-size: x-large;
        }
        .auto-style2 {
            width: 898px;
        }
        .auto-style3 {
            width: 95px;
        }
        .auto-style4 {
            font-size: x-large;
        }
        .auto-style5 {
            font-size: large;
        }
    </style>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div>
            <center>
                <h1>FORM TRABAJADORES</h1>
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style2">CodigoTrabajador</td>
                        <td class="auto-style3">:</td>
                        <td>
                            <!--Bootstrap en TextBox-->
                            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:Button ID="Button6" runat="server" CssClass="btn btn-secondary" Text="SEARCH" OnClick="BtnBuscar_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Nombre Trabajador</td>
                        <td class="auto-style3">:</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Horas Trabajadas</td>
                        <td class="auto-style3">:</td>
                        <td>
                            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Pago por Hora</td>
                        <td class="auto-style3">:</td>
                        <td>
                            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">Sueldo Semanal</td>
                        <td class="auto-style3">:</td>
                        <td>
                            <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                </table>
            </center>
        </div>

        <!--Bootstrap en botones-->
        <p style="text-align: center">
            <asp:Button ID="Button1" runat="server" Text="NEW" CssClass="btn btn-primary" OnClick="BtnNuevo_Click" />
            <asp:Button ID="Button2" runat="server" Text="SAVE" CssClass="btn btn-success" OnClick="BtnGuardar_Click" />
            <asp:Button ID="Button3" runat="server" Text="UPDATE" CssClass="btn btn-warning" OnClick="BtnModificar_Click" />
            <asp:Button ID="Button4" runat="server" Text="DELETE" CssClass="btn btn-danger" OnClick="BtnEliminar_Click" />
            <asp:Button ID="Button5" runat="server" Text="SHOW" CssClass="btn btn-info text-white" OnClick="BtnMostrar_Click"/>
            <asp:Button ID="Button7" runat="server" Text="CALCULAR" CssClass="btn btn-dark" OnClick="BtnCalcular_Click"/>
           <asp:Label ID="lblMensaje" runat="server" CssClass="fw-bold text-success"></asp:Label>

            <br />
<br /><br />
        </p>
            <center>
            <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Vertical">
                <AlternatingRowStyle BackColor="#DCDCDC" />
                <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
                <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#0000A9" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#000065" />
            </asp:GridView>
            </center>
        
    </form>
</body>
</html>
