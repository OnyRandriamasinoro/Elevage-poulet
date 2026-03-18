using System;
using AkoufreApp.DAL;
using System.Collections.Generic;

namespace AkoufreApp.Pages
{
    public partial class Lot : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RemplirRaces();
                RafraichirGrid();
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void RemplirRaces()
        {
            ddlRace.DataSource = RaceDAL.GetAllRaces();
            ddlRace.DataTextField = "Nom_Race";
            ddlRace.DataValueField = "ID_Race";
            ddlRace.DataBind();
        }

        private void RafraichirGrid()
        {
            GridLot.DataSource = LotDAL.GetLotsAvecStatistiques();
            GridLot.DataBind();
        }

        protected void btnEnregistrer_Click(object sender, EventArgs e)
        {
               int idRace;
                int nombre;
                DateTime dateE;
                decimal prix;

            // 1. Récupérer l'ID de la race
            if (!int.TryParse(ddlRace.SelectedValue, out idRace))
            {
                lblErreur.Text = "Race invalide.";
                return;
            }

            // 2. Récupérer le nombre
            if (!int.TryParse(txtNombre.Text, out nombre))
            {
                lblErreur.Text = "Nombre invalide.";
                return;
            }

            // 3. Récupérer la date
            if (!DateTime.TryParse(txtDate.Text, out dateE))
            {
                lblErreur.Text = "Date invalide (format attendu : yyyy-MM-dd).";
                return;
            }
            

            // 4. Récupérer le prix
            if (!decimal.TryParse(txtPrix.Text.Replace(".", ","), out prix))
            {
                // lblErreur.Text = "Prix invalide.";
                return;
            }

            // 5. Vérifier si c'est un lot issu d'éclosion
            bool estInterne = chkInterne.Checked;

            // 6. Ajouter le lot
            LotDAL.AjouterLot(idRace, nombre, dateE, prix, estInterne);

            // 7. Rafraîchir la grille
            RafraichirGrid();

            // 8. Vider les champs
            txtNombre.Text = "";
            txtPrix.Text = "";
            chkInterne.Checked = false;
            lblErreur.Text = "Lot tafiditra !";
        }
    }
}