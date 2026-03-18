namespace AkoufreApp.Models
{
    public class Croissance
    {
        public int ID_Croissance { get; set; }
        public int ID_Race { get; set; }
        public int Semaine { get; set; }
        public decimal Gain_poids { get; set; }
        public decimal Nourriture_necessaire { get; set; }
        public decimal Prix_Aliment_Gramme { get; set; }
    }
}