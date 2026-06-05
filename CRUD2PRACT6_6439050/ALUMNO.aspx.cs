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
    
    public partial class ALUMNO : System.Web.UI.Page
    {
        // Conexión a SQL Server
        SqlConnection cn = new SqlConnection(
        ConfigurationManager.ConnectionStrings["EscuelaAlumnosBD"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // Limpia los controles
        public void Limpiar()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";
           
            TextBox1.Focus();
        }

        // Mostrar registros en el GridView
        public void Mostrar()
        {
            SqlDataAdapter da = new SqlDataAdapter(
            "SELECT * FROM Alumno", cn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void btnNuevo_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            // Validar campos vacíos
            if (TextBox1.Text == "" ||
                TextBox2.Text == "" ||
                TextBox4.Text == "" ||
                TextBox6.Text == "" ||
                TextBox7.Text == "")
            {
                lblMensaje.Text = "Complete los campos obligatorios";
                return;
            }

            // Validar edad
            int edad;

            if (!int.TryParse(TextBox6.Text, out edad))
            {
                lblMensaje.Text = "La edad debe ser numérica";
                return;
            }
            cn.Open();

            SqlCommand cmd = new SqlCommand(
            "INSERT INTO Alumno VALUES(@Codigo,@PNombre,@SNombre,@PApellido,@SApellido,@Edad,@Direccion)", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@PNombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@SNombre", TextBox3.Text);
            cmd.Parameters.AddWithValue("@PApellido", TextBox4.Text);
            cmd.Parameters.AddWithValue("@SApellido", TextBox5.Text);
            cmd.Parameters.AddWithValue("@Edad", TextBox6.Text);
            cmd.Parameters.AddWithValue("@Direccion", TextBox7.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Alumno guardado correctamente";
            Limpiar();
        }

        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            //Validar edad
            int edad;

            if (!int.TryParse(TextBox6.Text, out edad))
            {
                lblMensaje.Text = "La edad debe ser numérica";
                return;
            }

            cn.Open();

            SqlCommand cmd = new SqlCommand(
            "UPDATE Alumno SET PrimerNombre=@PNombre,SegundoNombre=@SNombre,PrimerApellido=@PApellido,SegundoApellido=@SApellido,Edad=@Edad,Direccion=@Direccion WHERE CodigoAlumno=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.Parameters.AddWithValue("@PNombre", TextBox2.Text);
            cmd.Parameters.AddWithValue("@SNombre", TextBox3.Text);
            cmd.Parameters.AddWithValue("@PApellido", TextBox4.Text);
            cmd.Parameters.AddWithValue("@SApellido", TextBox5.Text);
            cmd.Parameters.AddWithValue("@Edad", TextBox6.Text);
            cmd.Parameters.AddWithValue("@Direccion", TextBox7.Text);

            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Alumno actualizado correctamente";
            Limpiar();
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            cn.Open();

            SqlCommand cmd = new SqlCommand(
            "DELETE FROM Alumno WHERE CodigoAlumno=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            cmd.ExecuteNonQuery();
            cn.Close();
            lblMensaje.Text = "Alumno eliminado correctamente";
            Limpiar();
        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            Mostrar();
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            Response.Redirect("MENUPRINCIPAL.aspx");
        }

        protected void Button7_Click(object sender, EventArgs e)
        {
            cn.Open();
            SqlCommand cmd = new SqlCommand(
            "SELECT * FROM Alumno WHERE CodigoAlumno=@Codigo", cn);
            cmd.Parameters.AddWithValue("@Codigo", TextBox1.Text);
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                TextBox2.Text = dr["PrimerNombre"].ToString();
                TextBox3.Text = dr["SegundoNombre"].ToString();
                TextBox4.Text = dr["PrimerApellido"].ToString();
                TextBox5.Text = dr["SegundoApellido"].ToString();
                TextBox6.Text = dr["Edad"].ToString();
                TextBox7.Text = dr["Direccion"].ToString();
                lblMensaje.Text = "Alumno encontrado";
            }
            else
            {
                lblMensaje.Text = "Alumno no encontrado";
            }
            cn.Close();
        }
    }
}