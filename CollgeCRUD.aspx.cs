using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Obedoza_SoftDev225262
{
    public partial class CollgeCRUD : System.Web.UI.Page
    {
        #region "INSERT"
        protected void lbtAddNewrecord_Click(object sender, EventArgs e)
        {
            PageAddEdit();
            btnSave.Visible = true;
            btnUpdate.Visible = false;

        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            SqlDataSource1.Insert();
        }
        protected void SqlDataSource1_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            PageInitialized();
            myMessage("New record added!");
        }
        #endregion

        #region "UPDATE"
        protected void lbtnEdit_Click(object sender, EventArgs e)
        {
            PageAddEdit();
            btnSave.Visible = false;
            btnUpdate.Visible = true;
        }
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = GridView1.SelectedRow;
            txtDescription.Text = row.Cells[2].Text;
            txtCode.Text = row.Cells[3].Text;
            SqlDataSource1.UpdateParameters[2].DefaultValue =
            GridView1.DataKeys[GridView1.SelectedIndex].Value.ToString();
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            SqlDataSource1.Update();
        }
        protected void SqlDataSource1_Updated(object sender, SqlDataSourceStatusEventArgs e)
        {
            PageInitialized();
            lblMessage.Visible = true;
            myMessage("Record Updated!");
        }
        #endregion
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Panel1.Visible = false;
                lblMessage.Visible = false;
            }
        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            lblMessage.Visible = true;
            lblMessage.ForeColor = System.Drawing.Color.Red;
            myMessage("Record deleted");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            PageInitialized();
        }
        #region "My Method"
        public void PageInitialized()
        {
            txtCode.Text = "";
            txtDescription.Text = "";
            Panel1.Visible = false;
            GridView1.Visible = true;
            lbtAddNewrecord.Visible = true;
        }

        public void PageAddEdit()
        {
            Panel1.Visible = true;
            GridView1.Visible = false;
            lbtAddNewrecord.Visible = false;
        }

        public void myMessage(string msg)
        {
            lblMessage.Visible = true;
            lblMessage.Text = msg;
        }
        #endregion

    }
}