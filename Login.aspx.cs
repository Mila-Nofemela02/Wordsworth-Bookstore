using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WordsworthBookstore
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            //DECLARATIONS
            string username;
            string password;

            //RETRIEVE VALUES FROM TEXTBOXES
            username = txtUsername.Text;
            password = txtPassword.Text;

            //LOOP THROUGH GRIDVIEW CELLS
            for (int i=0; i<GridView1.Rows.Count; i++)
            {
                if ((username == GridView1.Rows[i].Cells[6].Text && (password == GridView1.Rows[i].Cells[7].Text)))
                        { 
                          Response.Redirect("AdminHome.aspx");
                        }
            }

        }
    }
}