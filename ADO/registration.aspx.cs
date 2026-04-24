using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace ADO
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsubmit_Click(object sender, EventArgs e)

        {


            string gender;
                if(rbtnmale.Checked)
            {
                gender = "Male";
            }
            else
            {
                gender = "Female";
            }

            SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;Initial Catalog=register;Integrated Security=True");
            con.Open();
            SqlCommand cmd = new SqlCommand("insert into regstr values('" + txtname.Text + "','" + txtemail.Text + "','" + txtmobile.Text + "','" + txtpassword.Text + "','" + gender + "')", con);
            cmd.ExecuteNonQuery();
            con.Close();

            Response.Write("resgistration done successfully");

        }
    }
}