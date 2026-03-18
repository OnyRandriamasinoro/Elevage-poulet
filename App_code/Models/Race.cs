namespace AkoufreApp.Models
{
    public class Race
    {
        public int ID_Race { get; set; }
        public string Nom_Race { get; set; }
        public int Poids_initial { get; set; }
        public decimal Prix_Vente_Gramme { get; set; }
        public decimal Prix_Nourriture_Gramme { get; set; }
        public int Duree_Incubation { get; set; }
        public decimal Taux_Eclosion { get; set; }
        public int Capacite_Pondaison { get; set; }
        public decimal Prix_Vente_Oeuf { get; set; }
        public decimal Taux_Femelle { get; set; }
        public decimal Prix_Vente_lahy { get; set; }
        public decimal Prix_Vente_vavy { get; set; }
    }
}