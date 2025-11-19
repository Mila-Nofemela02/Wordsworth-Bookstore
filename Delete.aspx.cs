using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WordsworthBookstore
{
    public partial class Delete : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            IblConfirmation.Visible = true;
            btnCancel.Visible = true;
            btnConfirm.Visible = true;
        }

       
        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            SqlDataSource1.Delete();
            IblRecordDelete.Visible = true;
            btnConfirm.Visible = true;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            IblConfirmation.Visible = false;
            btnCancel.Visible = false;
            btnConfirm.Visible = false;
            IblRecordDelete.Visible = false;
        }
    }
}