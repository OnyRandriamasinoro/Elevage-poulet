using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data; 
using System.Linq; 
using AkoufreApp.Models;

namespace AkoufreApp.DAL
{
    public class LotDAL
    {
        public static List<Lot> GetAllLots()
        {
            List<Lot> lots = new List<Lot>();

            using(SqlConnection con = Database.GetConnection())
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Lot", con);
                SqlDataReader reader = cmd.ExecuteReader();

                while(reader.Read())
                {
                    Lot l = new Lot
                    {
                        ID_Lot = (int)reader["ID_Lot"],
                        ID_Race = (int)reader["ID_Race"],
                        Nombre_initial = (int)reader["Nombre_initial"],
                        Date_entree = (DateTime)reader["Date_entree"],
                        Prix_achat_total = (decimal)reader["Prix_achat_total"],
                        Est_Eclos_Interne = (bool)reader["Est_Eclos_Interne"]
                    };
                    lots.Add(l);
                }
            }

            return lots;
        }

        public static List<Lot> GetLotsAvecStatistiques()
        {
            var lots = GetAllLots();
            var races = RaceDAL.GetAllRaces();
            var suivis = SuiviDAL.GetAllSuivis();
            var liste = new List<Lot>();

            foreach (var l in lots)
            {
                var race = races.FirstOrDefault(r => r.ID_Race == l.ID_Race);

                int totalPondu = suivis.Where(s => s.ID_Lot == l.ID_Lot).Sum(s => s.Nb_Oeufs);

                int femelles = 0;
                int capaciteTotale = 0;

                if (race != null)
                {
                    femelles = (int)(l.Nombre_initial * race.Taux_Femelle / 100m);

                    // capacité max = femelles × capacité pondaison
                    capaciteTotale = femelles * race.Capacite_Pondaison;
                }
                liste.Add(new Lot {
                    ID_Lot = l.ID_Lot,
                    ID_Race = l.ID_Race,
                    Nombre_initial = l.Nombre_initial,
                    Prix_achat_total = l.Prix_achat_total,
                    Date_entree = l.Date_entree,
                    SuiviPonte = string.Format("{0} / {1}", totalPondu, capaciteTotale),
                    FemellesEstimees = femelles,
                    EstEpuise = (capaciteTotale > 0 && totalPondu >= capaciteTotale)
                });
            }
            return liste;
        }

        public static void AjouterLot(int idRace, int nombre, DateTime dateE, decimal prix, bool estInterne)
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string query = "INSERT INTO Lot (ID_Race, nombre_initial, date_entree, prix_achat_total, Est_Eclos_Interne) " +
                            "VALUES (@id, @nb, @dt, @px, @int)";
                
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", idRace);
                cmd.Parameters.AddWithValue("@nb", nombre);
                cmd.Parameters.AddWithValue("@dt", dateE);
                cmd.Parameters.AddWithValue("@px", prix);
                cmd.Parameters.AddWithValue("@int", estInterne);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public static DataTable GetAllLotsAvecRace()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string sql = @"
                    SELECT L.ID_Lot, L.ID_Race, L.nombre_initial, L.date_entree, L.prix_achat_total,
                        L.Est_Eclos_Interne, R.Nom_Race
                    FROM Lot L
                    JOIN Race R ON L.ID_Race = R.ID_Race
                    ORDER BY L.ID_Lot";

                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        public static Lot GetLotById(int idLot)
        {
            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();
                string sql = "SELECT * FROM Lot WHERE ID_Lot = @idLot";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@idLot", idLot);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new Lot
                    {
                        ID_Lot = (int)reader["ID_Lot"],
                        ID_Race = (int)reader["ID_Race"],
                        Nombre_initial = (int)reader["nombre_initial"],
                        Date_entree = (DateTime)reader["date_entree"],
                        Prix_achat_total = (decimal)reader["prix_achat_total"],
                        Est_Eclos_Interne = (bool)reader["Est_Eclos_Interne"]
                    };
                }
            }

            return null;
        }

                private static bool LotExisteDeja(DateTime dateEntree, int idRace)
        {
            return GetAllLots().Any(l => 
                l.Date_entree.Date == dateEntree.Date && 
                l.ID_Race == idRace && 
                l.Est_Eclos_Interne == true);
        }

        private static void CreerNouveauLotEclos(int idRace, int nombre, DateTime dateEclosion)
        {
            AjouterLot(idRace, nombre, dateEclosion, 0m, true);
        }

        public static void VerifierEtConvertirIncubations()
        {
            var suivisAvecOeufs = SuiviDAL.GetAllSuivis().Where(s => s.Nb_Oeufs > 0).ToList();
            var races = RaceDAL.GetAllRaces();

            foreach (var suivi in suivisAvecOeufs)
            {
                var lotParent = LotDAL.GetAllLots().FirstOrDefault(l => l.ID_Lot == suivi.ID_Lot);
                
                Race race = null;
                    if (lotParent != null)
                    {
                        race = races.FirstOrDefault(r => r.ID_Race == lotParent.ID_Race);
                    }

                if (race != null)
                {
                    DateTime dateEclosionPrevue = suivi.Date_Jour.AddDays(race.Duree_Incubation);

                    if (dateEclosionPrevue <= DateTime.Now && !LotExisteDeja(dateEclosionPrevue, race.ID_Race))
                    {
                        int poussinsNes = (int)(suivi.Nb_Oeufs * (race.Taux_Eclosion / 100m));

                        int poussinsFemelles = (int)(poussinsNes * race.Taux_Femelle / 100m);

                        CreerNouveauLotEclos(race.ID_Race, poussinsFemelles, dateEclosionPrevue);                    }
                }
            }
        }

        public static Recap GetRecapParLotEtDate(Lot lot, DateTime dateProjection)
        {
            var race = RaceDAL.GetAllRaces().FirstOrDefault(r => r.ID_Race == lot.ID_Race);
            var suivis = SuiviDAL.GetAllSuivis().Where(s => s.ID_Lot == lot.ID_Lot).ToList();
            var croissances = CroissanceDAL.GetAllCroissances().Where(c => c.ID_Race == lot.ID_Race).ToList();

            if (race == null) return null;

            // --- LOGIQUE DE L'ÂGE ---
            int ageTotalJours = (dateProjection - lot.Date_entree).Days;
            if (ageTotalJours < 0) ageTotalJours = 0;

            int semainesPleines = ageTotalJours / 7;
            int joursRestants = ageTotalJours % 7;

            decimal poidsCumule = race.Poids_initial;
            decimal consoTotaleUnitaire = 0; 
            decimal coutAlimentTotalLot = 0;
            int effectif = lot.Nombre_initial;

            for (int jour = 1; jour <= ageTotalJours; jour++)
            {
                var semaine = (jour - 1) / 7 + 1;
                var croiss = croissances.FirstOrDefault(c => c.Semaine == semaine);
                if (croiss == null) continue;

                decimal gainJour = croiss.Gain_poids / 7m;
                decimal consoJour = croiss.Nourriture_necessaire / 7m;

                poidsCumule += gainJour;
                consoTotaleUnitaire += consoJour;
                coutAlimentTotalLot += consoJour * race.Prix_Nourriture_Gramme * effectif;

                int mortsJour = suivis.Where(s => s.Date_Jour.Date == lot.Date_entree.AddDays(jour).Date).Sum(s => s.Nb_Morts);
                effectif -= mortsJour;
            }

            int mortsTotaux = suivis.Where(s => s.Date_Jour <= dateProjection).Sum(s => s.Nb_Morts);
            int effectifFinal = lot.Nombre_initial - mortsTotaux;

            // --- LOGIQUE DE VENTE PAR GENRE (ADAPTÉE) ---
            decimal nbFemelles = 0;
            decimal nbMales = 0;

            // Si le lot a été acheté (Prix > 0), c'est 100% femelles
            if (lot.Prix_achat_total > 0)
            {
                nbFemelles = effectifFinal;
                nbMales = 0;
            }
            else 
            {
                decimal tauxF = race.Taux_Femelle / 100m;
                nbFemelles = effectifFinal * tauxF;
                nbMales = effectifFinal - nbFemelles;
            }

            decimal valeurFemelles = nbFemelles * poidsCumule * race.Prix_Vente_vavy;
            decimal valeurMales = nbMales * poidsCumule * race.Prix_Vente_lahy;
            decimal valeurPoulet = valeurFemelles + valeurMales;


            int totalOeufsNonEclos = LotDAL.GetOeufsNonEclosParLot(lot.ID_Lot, dateProjection);
            decimal valeurOeufs = totalOeufsNonEclos * race.Prix_Vente_Oeuf;

            decimal TotalMivoaka = lot.Prix_achat_total + coutAlimentTotalLot;
            decimal TotalMiditra = valeurPoulet + valeurOeufs;
            decimal benefice = TotalMiditra - TotalMivoaka;

            return new Recap
            {
                ID_Lot = lot.ID_Lot,
                Nom_Race = race.Nom_Race,
                AgeSemaine = semainesPleines.ToString() + " sem " + joursRestants.ToString() + " j",
                Morts = mortsTotaux,
                EffectifRestant = effectifFinal,
                PoidsMoyen = poidsCumule.ToString("N2") + " g",
                Consommation = consoTotaleUnitaire.ToString("N2") + " g",
                PrixAchat = lot.Prix_achat_total,
                CoutNourriture = coutAlimentTotalLot.ToString("N0") + " Ar",
                ValeurPoulet = valeurPoulet.ToString("N0") + " Ar",
                ValeurOeufs = valeurOeufs.ToString("N0") + " Ar",
                Benefice = benefice.ToString("N0") + " Ar",
                TotalMivoaka = TotalMivoaka.ToString("N0") + " Ar",
                TotalMiditra = TotalMiditra.ToString("N0") + " Ar",
                ValeurTotaleVavy = valeurFemelles.ToString("N0") + " Ar",
                ValeurTotaleLahy = valeurMales.ToString("N0") + " Ar",
            };
        }

        public static decimal CalculGainJournalier(decimal gainSemaine)
        {
            return gainSemaine / 7m;
        }

        public static decimal CalculNourritureJournalier(decimal nourritureSemaine)
        {
            return nourritureSemaine / 7m;
        }

        public static int GetAtodyAzoTotalParLot(int idLot)
        {
            var suivis = SuiviDAL.GetAllSuivis();
            return suivis.Where(s => s.ID_Lot == idLot).Sum(s => s.Nb_Oeufs);
        }

        public static int GetOeufsNonEclosParLot(int idLot, DateTime dateProjection)
        {
            var lot = GetLotById(idLot);
            if (lot == null) return 0;

            var race = RaceDAL.GetAllRaces().FirstOrDefault(r => r.ID_Race == lot.ID_Race);
            if (race == null) return 0;

            // Correction : On ne prend que les suivis qui ont eu lieu AVANT ou LE JOUR de la projection
            var suivis = SuiviDAL.GetAllSuivis()
                .Where(s => s.ID_Lot == idLot && s.Nb_Oeufs > 0 && s.Date_Jour <= dateProjection)
                .ToList();

            int totalOeufsNonEclos = suivis
                .Where(s => s.Date_Jour.AddDays(race.Duree_Incubation) > dateProjection)
                .Sum(s => s.Nb_Oeufs);

            return totalOeufsNonEclos;
        }

        
    }
}