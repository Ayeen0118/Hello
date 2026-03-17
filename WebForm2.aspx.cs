using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Obedoza_SoftDev225262
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnRadioButton_Click(object sender, EventArgs e)
        {
            RadioButton selectedRadioButton = Controls.OfType<RadioButton>().FirstOrDefault
                 (rb => rb.GroupName == "Yearlevel" && rb.Checked);

            if (selectedRadioButton != null)
            {
                var val1 = "";

                switch (selectedRadioButton.ID)
                {
                    case "rdbtn1":
                        val1 = rdbtn1.Text;
                        break;

                    case "rdbtn2":
                        val1 = rdbtn2.Text;
                        break;

                    case "rdbnt3":
                        val1 = rdbtn3.Text;
                        break;

                    case "rdbtn4":
                        val1 = rdbtn4.Text;
                        break;
                }
                LblRadioButton.Text = "The year level selected is " + val1;

            }
        }
    }
}