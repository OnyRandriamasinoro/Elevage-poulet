using System;
using System.Data;
using AkoufreApp.DAL;
using AkoufreApp.Models;

namespace AkoufreApp.Pages
{
    public partial class LotDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if(Request.QueryString["idLot"] != null)
                {
                    int idLot = int.Parse(Request.QueryString["idLot"]);
                    AfficherDetailsLot(idLot);
                }
            }
        }

        private void AfficherDetailsLot(int idLot)
        {
            // Récupère le lot
            AkoufreApp.Models.Lot lot = LotDAL.GetLotById(idLot);
            if (lot == null) return;

            // Récupère la race
            AkoufreApp.Models.Race race = RaceDAL.GetRaceById(lot.ID_Race);

            // Récupère les suivis quotidiens
            var suivis = SuiviDAL.GetAllSuivis(); // Tu peux filtrer par lot
            var suivisLot = suivis.FindAll(s => s.ID_Lot == idLot);

            // Récupère les croissances pour cette race
            var croissances = CroissanceDAL.GetAllCroissances(); 
            var croissancesRace = croissances.FindAll(c => c.ID_Race == race.ID_Race);

            // Construire un DataTable pour afficher dans le GridView
            DataTable dt = new DataTable();
            dt.Columns.Add("Semaine");
            dt.Columns.Add("Gain_Poids");
            dt.Columns.Add("Nourriture_necessaire");
            dt.Columns.Add("Nb_Morts");
            dt.Columns.Add("Nb_Oeufs");
            dt.Columns.Add("Poids_Moyen");
            dt.Columns.Add("Valeur_Estimee");

            // Exemple : calculer semaine, poids moyen et valeur
            int effectif = lot.Nombre_initial;
            int poids = race.Poids_initial;

            foreach(var c in croissancesRace)
            {
                DataRow row = dt.NewRow();

                row["Semaine"] = c.Semaine;
                row["Gain_Poids"] = c.Gain_poids;
                row["Nourriture_necessaire"] = c.Nourriture_necessaire;

                // Suivi de cette semaine
                var suiviSemaine = suivisLot.FindAll(s => GetSemaine(lot.Date_entree, s.Date_Jour) == c.Semaine);
                int morts = 0, oeufs = 0;
                foreach(var s in suiviSemaine)
                {
                    morts += s.Nb_Morts;
                    oeufs += s.Nb_Oeufs;
                }
                effectif -= morts;
                row["Nb_Morts"] = morts;
                row["Nb_Oeufs"] = oeufs;

                // Poids moyen
                poids += (int)c.Gain_poids;
                row["Poids_Moyen"] = poids;

                // Valeur estimée
                row["Valeur_Estimee"] = poids * race.Prix_Vente_Gramme * effectif;

                dt.Rows.Add(row);
            }

            GridLotDetail.DataSource = dt;
            GridLotDetail.DataBind();
        }

        // Fonction utilitaire pour calculer la semaine depuis l'entrée
        private int GetSemaine(DateTime dateEntree, DateTime dateSuivi)
        {
            return (int)((dateSuivi - dateEntree).TotalDays / 7) + 1; // S1 = première semaine
        }
    }
}