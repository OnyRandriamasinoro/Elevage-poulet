using System;
namespace AkoufreApp.Models
{
    public class Suivi
    {
        public int ID_Suivi { get; set; }
        public int ID_Lot { get; set; }
        public DateTime Date_Jour { get; set; }
        public int Nb_Morts { get; set; }
        public int Nb_Oeufs { get; set; }
    }
}