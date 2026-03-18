using System;
using System.Collections.Generic;
using System.Linq;
using AkoufreApp.DAL;
using AkoufreApp.Models;

namespace AkoufreApp.Pages
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Vérifier les éclosions au chargement
                LotDAL.VerifierEtConvertirIncubations();
                
                // Charger les données
                CalculerDonneesDashboard();
                ChargerLots();
            }
        }

        private void CalculerDonneesDashboard()
        {
            var lots = LotDAL.GetAllLots();
            var recapList = lots.Select(l => LotDAL.GetRecapParLotEtDate(l, DateTime.Now)).ToList();

            decimal totalAliment = 0;
            decimal totalViande = 0;
            decimal totalOeufs = 0;
            decimal totalMivoaka = 0;
            decimal totalMiditra = 0;
            decimal totalBenefice = 0;

            foreach (var r in recapList)
            {
                totalAliment += ParseMonnaie(r.CoutNourriture);
                totalViande += ParseMonnaie(r.ValeurPoulet);
                totalOeufs += ParseMonnaie(r.ValeurOeufs);
                totalMivoaka += ParseMonnaie(r.TotalMivoaka);
                totalMiditra += ParseMonnaie(r.TotalMiditra);
                totalBenefice += ParseMonnaie(r.Benefice);
            }

            GridDashboard.DataSource = recapList;
            GridDashboard.DataBind();

            if (GridDashboard.FooterRow != null)
            {
                SetFooterLabel("lblTotalCoutAliment", totalAliment);
                SetFooterLabel("lblTotalViande", totalViande);
                SetFooterLabel("lblTotalOeufs", totalOeufs);
                SetFooterLabel("lblTotalMivoaka", totalMivoaka, true); 
                SetFooterLabel("lblTotalMiditra", totalMiditra, false, true); 
                
                var lblBenef = (System.Web.UI.WebControls.Label)GridDashboard.FooterRow.FindControl("lblTotalBenefice");
                if (lblBenef != null)
                {
                    lblBenef.Text = totalBenefice.ToString("N0") + " Ar";
                    lblBenef.ForeColor = totalBenefice >= 0 ? System.Drawing.Color.Green : System.Drawing.Color.Red;
                }
            }
        }

        private decimal ParseMonnaie(string valeur)
        {
            if (string.IsNullOrEmpty(valeur)) return 0;
            string clean = valeur.Replace(" Ar", "").Replace(" ", "").Replace("\u00A0", "");
            decimal result;
            return decimal.TryParse(clean, out result) ? result : 0;
        }

        private void SetFooterLabel(string id, decimal valeur, bool isDanger = false, bool isSuccess = false)
        {
            var lbl = (System.Web.UI.WebControls.Label)GridDashboard.FooterRow.FindControl(id);
            if (lbl != null)
            {
                lbl.Text = valeur.ToString("N0") + " Ar";
                if (isDanger) lbl.ForeColor = System.Drawing.Color.Red;
                if (isSuccess) lbl.ForeColor = System.Drawing.Color.Green;
            }
        }

        private void ChargerLots()
        {
            var lots = LotDAL.GetAllLots();
            ddlLotSimul.DataSource = lots;
            ddlLotSimul.DataValueField = "ID_Lot";
            ddlLotSimul.DataBind();
            ddlLotSimul.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Choisir un lot", "0"));
        }

        protected void SimulerValeur(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtDateSimul.Text) || ddlLotSimul.SelectedValue == "0") return;

            DateTime dateProjection = DateTime.Parse(txtDateSimul.Text);
            int idLot = int.Parse(ddlLotSimul.SelectedValue);

            var lot = LotDAL.GetLotById(idLot);
            if (lot == null) return;

            var recap = LotDAL.GetRecapParLotEtDate(lot, dateProjection);
            if (recap == null)
            {
                ResetLabels("Erreur de simulation");
                return;
            }
            lblAgeSimul.Text = recap.AgeSemaine;
            lblPoidsSimul.Text = recap.PoidsMoyen;
            lblConsoSimul.Text = recap.Consommation; 
            lblCoutAlimentSimul.Text = recap.CoutNourriture;
            lblValeurPouletSimul.Text = recap.ValeurPoulet;
            lblPrixL.Text = recap.ValeurTotaleLahy;
            lblPrixV.Text = recap.ValeurTotaleVavy;
            lblValeurMivoakaSimul.Text = recap.TotalMivoaka;
            lblValeurMiditraSimul.Text = recap.TotalMiditra;
            lblValeurOeufsSimul.Text = recap.ValeurOeufs;

            if (decimal.Parse(recap.Benefice.Replace(" Ar","")) >= 0)
                lblBeneficeSimul.ForeColor = System.Drawing.Color.Green;
            else
                lblBeneficeSimul.ForeColor = System.Drawing.Color.Red;

            lblBeneficeSimul.Text = recap.Benefice;
        }

        private void ResetLabels(string message)
        {
            lblAgeSimul.Text = message;
            lblPoidsSimul.Text = "-";
            lblConsoSimul.Text = "-";
            lblCoutAlimentSimul.Text = "-";
            lblValeurPouletSimul.Text = "-";
            lblValeurOeufsSimul.Text = "-";
            lblBeneficeSimul.Text = "-";
        }
    }
}