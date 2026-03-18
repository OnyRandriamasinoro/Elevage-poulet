using System;
using AkoufreApp.DAL;

namespace AkoufreApp.Pages
{
    public partial class Race : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                RafraichirListe();
            }
        }

        private void RafraichirListe()
        {
            GridRace.DataSource = RaceDAL.GetAllRaces();
            GridRace.DataBind();
        }

        protected void btnAjouter_Click(object sender, EventArgs e)
        {
            try 
            {
                // Récupération et conversion des données
                string nom = txtNom.Text;
                int poids = int.Parse(txtPoidsInit.Text);
                decimal prixV = decimal.Parse(txtPrixVente.Text.Replace(".", ","));
                decimal prixN = decimal.Parse(txtPrixNourriture.Text.Replace(".", ","));
                int duree = int.Parse(txtDuree.Text);
                decimal tauxE = decimal.Parse(txtTauxEclosion.Text.Replace(".", ","));
                int capaciteP = int.Parse(txtTauxCapacitePondaison.Text.Replace(".", ","));
                decimal tauxF = int.Parse(txtTauxFemelle.Text.Replace(".", ","));

                decimal prixVO = decimal.Parse(txtPrixVenteOeufs.Text.Replace(".", ","));

                // Appel de la DAL
                RaceDAL.AjouterRace(nom, poids, prixV, prixN, duree, tauxE, capaciteP, prixVO, tauxF);

                // Reset des champs et mise à jour de la grille
                txtNom.Text = "";
                txtPoidsInit.Text = "";
                txtPrixVente.Text = "";
                txtPrixNourriture.Text = "";
                txtDuree.Text = "";
                txtTauxEclosion.Text = "";
                txtTauxCapacitePondaison.Text = "";
                txtTauxFemelle.Text = "";
                txtPrixVenteOeufs.Text = "";
                
                RafraichirListe();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Erreur : " + ex.Message + "');</script>");
            }
        }
    }
}