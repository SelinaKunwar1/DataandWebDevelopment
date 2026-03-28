using System;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public void SetPageTitle(string title)
        {
            litPageTitle.Text = title;
        }
    }
}
