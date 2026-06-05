using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUD2PRACT6_6439050
{
    public partial class MATERIA : System.Web.UI.Page
    {
        //Conexion a SQL server
      SqlConnection cn = new SqlConnection(
      ConfigurationManager.ConnectionStrings["EscuelaAlumnosBD"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GridView1.Visible = false;
            }
        }

        public void Limpiar()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";

            TextBox1.Focus();
        }

        public void Mostrar()
        {
            SqlDataAdapter da = new SqlDataAdapter(
            "SELECT * FROM Materia", cn);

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
            //Validacion de campos
            if (TextBox1.Text == "" ||
        TextBox2.Text == "" ||
        TextBox3.Text == "")
            {
                lblMensaje.Text = "Complete los campos obligatorios";
                return;
            }

            //Validacion de UV
            int uv;
            if (!int.TryParse(TextBox3.Text, out uv))
            {
                lblMensaje.Text = "UV debe ser numérico";
                return;
            }

            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "INSERT INTO Materia VALUES(@Codigo,@Nombre,@UV,@Pre)", cn);

            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@UV", TextBox3.Text);
            cmd.Parameters.AddWithValue("@Pre", TextBox4.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Materia guardada correctamente";
        }

        protected void BtnModificar_Click(object sender, EventArgs e)
        {
            int uv;

            if (!int.TryParse(TextBox3.Text, out uv))
            {
                lblMensaje.Text = "UV debe ser numérico";
                return;
            }

            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "UPDATE Materia SET NombreMateria=@Nombre, UV=@UV, Prerequisitos=@Pre WHERE CodigoMateria=@Codigo", cn);

            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@Nombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@UV", TextBox3.Text);
            cmd.Parameters.AddWithValue("@Pre", TextBox4.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Materia actualizada correctamente";
        }

        protected void BtnEliminar_Click(object sender, EventArgs e)
        {
            //Validacion al eliminar materias
            if (TextBox1.Text == "")
            {
                lblMensaje.Text = "Ingrese el código de la materia";
                return;
            }

            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "DELETE FROM Materia WHERE CodigoMateria=@Codigo", cn);

            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Materia eliminada correctamente";
        }

        protected void BtnMostrar_Click(object sender, EventArgs e)
        {
            Mostrar();
            GridView1.Visible = true;
        }

        protected void BtnMenu_Click(object sender, EventArgs e)
        {
            Response.Redirect("MENUPRINCIPAL.aspx");
        }

        protected void BtnBuscar_Click(object sender, EventArgs e)
        {
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "SELECT * FROM Materia WHERE CodigoMateria=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                TextBox2.Text = dr["NombreMateria"].ToString();
                TextBox3.Text = dr["UV"].ToString();
                TextBox4.Text = dr["Prerequisitos"].ToString();
                lblMensaje.Text = "Materia encontrada";
            }
            else
            {
                lblMensaje.Text = "Materia no encontrada";
            }

            cn.Close();
        }
    }

}