using System;
using System.Data;
using System.Collections.Generic;
using System.Data.SqlClient;
using AkoufreApp.Models;

namespace AkoufreApp.DAL
{
    public static class SuiviDAL
    {
        public static void AjouterSuivi(int idLot, DateTime dateJ, int morts, int oeufs)
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string sql = "INSERT INTO Suivi (ID_Lot, Date_Jour, Nb_Morts, Nb_Oeufs) VALUES (@lot, @date, @morts, @oeufs)";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@lot", idLot);
                cmd.Parameters.AddWithValue("@date", dateJ);
                cmd.Parameters.AddWithValue("@morts", morts);
                cmd.Parameters.AddWithValue("@oeufs", oeufs);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public static DataTable GetRecentSuivis()
        {
            using (SqlConnection con = Database.GetConnection())
            {
                string sql = @"SELECT TOP 10 S.Date_Jour, R.Nom_Race, S.Nb_Morts, S.Nb_Oeufs 
                               FROM Suivi S 
                               JOIN Lot L ON S.ID_Lot = L.ID_Lot 
                               JOIN Race R ON L.ID_Race = R.ID_Race 
                               ORDER BY S.Date_Jour DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        public static List<Suivi> GetAllSuivis()
        {
            List<Suivi> suivis = new List<Suivi>();

            using(SqlConnection con = Database.GetConnection())
            {
                con.Open();
                string sql = "SELECT * FROM Suivi";
                SqlCommand cmd = new SqlCommand(sql, con);
                SqlDataReader reader = cmd.ExecuteReader();

                while(reader.Read())
                {
                    suivis.Add(new Suivi
                    {
                        ID_Suivi = (int)reader["ID_Suivi"],
                        ID_Lot = (int)reader["ID_Lot"],
                        Date_Jour = (DateTime)reader["Date_Jour"],
                        Nb_Morts = (int)reader["Nb_Morts"],
                        Nb_Oeufs = (int)reader["Nb_Oeufs"]
                    });
                }
            }

            return suivis;
        }
    }
}