using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using AkoufreApp.Models;

namespace AkoufreApp.DAL
{
    public class CroissanceDAL
    {
        public static List<Croissance> GetAllCroissances()
        {
            List<Croissance> croissances = new List<Croissance>();

            using(SqlConnection con = Database.GetConnection())
            {
                con.Open();
                string sql = "SELECT * FROM Croissance";
                SqlCommand cmd = new SqlCommand(sql, con);
                SqlDataReader reader = cmd.ExecuteReader();

                while(reader.Read())
                {
                    croissances.Add(new Croissance
                    {
                        ID_Croissance = (int)reader["ID_Croissance"],
                        ID_Race = (int)reader["ID_Race"],
                        Semaine = (int)reader["Semaine"],
                        Gain_poids = (decimal)reader["Gain_poids"],
                        Nourriture_necessaire = (decimal)reader["Nourriture_necessaire"],
                        Prix_Aliment_Gramme = (decimal)reader["Prix_Aliment_Gramme"]
                    });
                }
            }

            return croissances;
        }

    }
}