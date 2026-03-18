using System;

namespace AkoufreApp.Models
{
    public class Recap
    {
        public int ID_Lot { get; set; }
        public string Nom_Race { get; set; }
        public string  AgeSemaine { get; set; }
        public int EffectifRestant { get; set; }
        public int Morts { get; set; }
        public string PoidsMoyen { get; set; }
        public string Consommation { get; set; }
        public decimal PrixAchat { get; set; }
        public string CoutNourriture { get; set; }
        public string ValeurPoulet { get; set; } 
        public string ValeurOeufs { get; set; }
        public string ValeurActuelle { get; set; }
        public string Benefice { get; set; } 
        public string TotalMivoaka { get; set; }
        public string TotalMiditra { get; set; }
        public string ValeurTotaleLahy { get; set; }
        public string ValeurTotaleVavy { get; set; }
    }
}