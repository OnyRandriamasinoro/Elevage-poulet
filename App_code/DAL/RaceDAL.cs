using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using AkoufreApp.Models;

namespace AkoufreApp.DAL
{
    public class RaceDAL
    {
        public static List<Race> GetAllRaces()
        {
            List<Race> races = new List<Race>();

            using(SqlConnection con = Database.GetConnection())
            {
                con.Open();
                string sql = "SELECT * FROM Race";
                SqlCommand cmd = new SqlCommand(sql, con);
                SqlDataReader reader = cmd.ExecuteReader();

                while(reader.Read())
                {
                    races.Add(new Race
                    {
                        ID_Race = Convert.ToInt32(reader["ID_Race"]),
                        Nom_Race = reader["Nom_Race"].ToString(),
                        Poids_initial = Convert.ToInt32(reader["Poids_initial"]),
                        
                        Prix_Vente_Gramme = Convert.ToDecimal(reader["Prix_Vente_Gramme"]),
                        Prix_Nourriture_Gramme = Convert.ToDecimal(reader["prix_nourriture_par_gramme"]),
                        
                        Duree_Incubation = Convert.ToInt32(reader["Duree_Incubation"]),
                        Taux_Eclosion = Convert.ToDecimal(reader["Taux_Eclosion"]),
                        
                        Capacite_Pondaison = Convert.ToInt32(reader["Capacite_Pondaison"]),
                        
                        Prix_Vente_Oeuf = Convert.ToDecimal(reader["Prix_Vente_Oeuf"]),

                        Prix_Vente_vavy = (decimal)reader["Prix_Vente_vavy"],
                        Prix_Vente_lahy = (decimal)reader["Prix_Vente_lahy"],
                        
                        Taux_Femelle = Convert.ToDecimal(reader["Taux_Femelle"]) 
                    });
                }
            }

            return races;
        }

        public static Race GetRaceById(int idRace)
        {
            using (SqlConnection con = Database.GetConnection())
            {
                con.Open();
                string sql = "SELECT * FROM Race WHERE ID_Race = @idRace";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@idRace", idRace);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new Race
                    {
                        ID_Race = (int)reader["ID_Race"],
                        Nom_Race = reader["Nom_Race"].ToString(),
                        Poids_initial = (int)reader["Poids_initial"],
                        Prix_Vente_Gramme = (decimal)reader["Prix_Vente_Gramme"],
                        Prix_Nourriture_Gramme = (decimal)reader["prix_nourriture_par_gramme"],
                        Duree_Incubation = (int)reader["Duree_Incubation"],
                        Taux_Eclosion = (decimal)reader["Taux_Eclosion"],
                        Prix_Vente_Oeuf = (decimal)reader["Prix_Vente_Oeuf"],
                        Taux_Femelle = (decimal)reader["Taux_Femelle"],
                    };
                }
            }

            return null; 
        }

        public static void AjouterRace(string nom, int poids, decimal prixV, decimal prixN, int duree, decimal tauxE, int capaciteP, decimal prixVO, decimal tauxF )
        {
            using (System.Data.SqlClient.SqlConnection con = Database.GetConnection())
            {
                string sql = "INSERT INTO Race (Nom_Race, Poids_initial, Prix_Vente_Gramme, prix_nourriture_par_gramme, Duree_Incubation, Taux_Eclosion, Capacite_Pondaison, Prix_Vente_Oeuf, Taux_Femelle) " +
                            "VALUES (@nom, @poids, @pv, @pn, @di, @te, @cp, @pvo, @tf)";
                
                System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@nom", nom);
                cmd.Parameters.AddWithValue("@poids", poids);
                cmd.Parameters.AddWithValue("@pv", prixV);
                cmd.Parameters.AddWithValue("@pn", prixN);
                cmd.Parameters.AddWithValue("@di", duree);
                cmd.Parameters.AddWithValue("@te", tauxE);
                cmd.Parameters.AddWithValue("@cp", capaciteP);
                cmd.Parameters.AddWithValue("@tf",tauxF);
                cmd.Parameters.AddWithValue("@pvo", prixVO);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}