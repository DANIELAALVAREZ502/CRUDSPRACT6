using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUD3PRACT6_6439050
{
    public partial class FORMTRABAJADOR : System.Web.UI.Page
    {
        //Conexion a SQL Server
        SqlConnection cn = new SqlConnection(
        ConfigurationManager.ConnectionStrings["EmpresaBD"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        public void Limpiar()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";

            TextBox1.Focus();
        }

        public void Mostrar()
        {
            SqlDataAdapter da = new SqlDataAdapter(
            "SELECT * FROM Trabajador", cn);
            DataTable dt = new DataTable();   
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void BtnNuevo_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        protected void BtnGuardar_Click(object sender, EventArgs e)
        {
            //validacion de campos
            if (TextBox1.Text == "" ||
            TextBox2.Text == "" ||
            TextBox3.Text == "" ||
            TextBox4.Text == "")
            {
                lblMensaje.Text = "Complete los campos obligatorios";
                return;
            }

            int horas;
            if (!int.TryParse(TextBox3.Text, out horas))
            {
                lblMensaje.Text = "Horas trabajadas inválidas";
                return;
            }

            decimal pago;
            if (!decimal.TryParse(TextBox4.Text, out pago))
            {
                lblMensaje.Text = "Pago por hora inválido";
                return;
            }

            decimal sueldo = horas * pago;
            TextBox5.Text = sueldo.ToString();
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "INSERT INTO Trabajador VALUES(@Codigo,@Nombre,@Horas,@Pago,@Sueldo)", cn);

            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@Horas", TextBox3.Text);
            cmd.Parameters.AddWithValue("@Pago", TextBox4.Text);
            cmd.Parameters.AddWithValue("@Sueldo", TextBox5.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Trabajador guardado correctamente";
        }

        protected void BtnModificar_Click(object sender, EventArgs e)
        {
            //validacion horas
            int horas;
            if (!int.TryParse(TextBox3.Text, out horas))
            {
                lblMensaje.Text = "Horas trabajadas inválidas";
                return;
            }

            //validacion pagos
            decimal pago;
            if (!decimal.TryParse(TextBox4.Text, out pago))
            {
                lblMensaje.Text = "Pago por hora inválido";
                return;
            }

            decimal sueldo = horas * pago;
            TextBox5.Text = sueldo.ToString();
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "UPDATE Trabajador SET NombreTrabajador=@Nombre,HorasTrabajadas=@Horas,PagoHora=@Pago,SueldoSemanal=@Sueldo WHERE CodigoTrabajador=@Codigo", cn);

            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@Horas", TextBox3.Text);
            cmd.Parameters.AddWithValue("@Pago", TextBox4.Text);
            cmd.Parameters.AddWithValue("@Sueldo", TextBox5.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Trabajador actualizado correctamente";
        }

        protected void BtnEliminar_Click(object sender, EventArgs e)
        {
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "DELETE FROM Trabajador WHERE CodigoTrabajador=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Trabajador eliminado correctamente";
            Limpiar();
        }

        protected void BtnMostrar_Click(object sender, EventArgs e)
        {
            Mostrar();
        }

        protected void BtnCalcular_Click(object sender, EventArgs e)
        {
            int horas;
            if (!int.TryParse(TextBox3.Text, out horas))
            {
                lblMensaje.Text = "Horas trabajadas inválidas";
                return;
            }

            decimal pago;
            if (!decimal.TryParse(TextBox4.Text, out pago))
            {
                lblMensaje.Text = "Pago por hora inválido";
                return;
            }

            //Ejercicio 14 formula
            decimal sueldo = horas * pago;
            TextBox5.Text = sueldo.ToString();
            lblMensaje.Text = "Sueldo calculado correctamente";
        }

        protected void BtnBuscar_Click(object sender, EventArgs e)
        {
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "SELECT * FROM Trabajador WHERE CodigoTrabajador=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                TextBox2.Text = dr["NombreTrabajador"].ToString();
                TextBox3.Text = dr["HorasTrabajadas"].ToString();
                TextBox4.Text = dr["PagoHora"].ToString();
                TextBox5.Text = dr["SueldoSemanal"].ToString();
                lblMensaje.Text = "Trabajador encontrado";
            }
            else
            {
                lblMensaje.Text = "Trabajador no encontrado";
            }
            cn.Close();
        }

    }
}