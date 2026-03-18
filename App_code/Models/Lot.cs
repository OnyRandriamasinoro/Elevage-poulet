using System; 
using System.Collections.Generic;
namespace AkoufreApp.Models
{
    public class Lot
    {
        public int ID_Lot { get; set; }
        public int ID_Race { get; set; }
        public int Nombre_initial { get; set; }
        public DateTime Date_entree { get; set; }
        public decimal Prix_achat_total { get; set; }
        public bool Est_Eclos_Interne { get; set; }
        public string SuiviPonte { get; set; } 
        public bool EstEpuise { get; set; }
        public int FemellesEstimees { get; set; }
    }
}