using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace ADO
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;Initial Catalog=logindetails;Integrated Security=True");
            con.Open();

            SqlCommand cmd = new SqlCommand("insert into logindetail values('" + txtusername.Text + "','" + txtpsswrd.Text + "')", con);

            cmd.ExecuteNonQuery();

            Response.Write("login details submitted Successfully");

            con.Close();
        }
    }
}