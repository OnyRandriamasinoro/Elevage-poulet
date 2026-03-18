using System;
using AkoufreApp.DAL;

namespace AkoufreApp.Pages
{
    public partial class SuiviQuotidien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                ChargerLots();
                RafraichirGrid();
            }
        }

        private void ChargerLots()
        {
            // On récupère les lots pour les mettre dans la liste déroulante
            ddlLot.DataSource = LotDAL.GetAllLots();
            ddlLot.DataTextField = "ID_Lot"; // Tu pourras changer par un nom plus parlant
            ddlLot.DataValueField = "ID_Lot";
            ddlLot.DataBind();
        }

        private void RafraichirGrid()
        {
            GridSuivi.DataSource = SuiviDAL.GetRecentSuivis();
            GridSuivi.DataBind();
        }

        protected void btnEnregistrer_Click(object sender, EventArgs e)
        {
            int idLot = int.Parse(ddlLot.SelectedValue);
            DateTime dateS = DateTime.Parse(txtDate.Text);
            int morts = int.Parse(txtMorts.Text);
            int oeufs = int.Parse(txtOeufs.Text);

            SuiviDAL.AjouterSuivi(idLot, dateS, morts, oeufs);

            RafraichirGrid();
            
            // Reset des compteurs pour éviter les doubles saisies
            txtMorts.Text = "0";
            txtOeufs.Text = "0";
        }
    }
}