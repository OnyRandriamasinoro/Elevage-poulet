using System.Configuration;
using System.Data.SqlClient;

namespace AkoufreApp.DAL
{
    public class Database
    {
        public static SqlConnection GetConnection()
        {
            string connString = ConfigurationManager.ConnectionStrings["Akoufre"].ConnectionString;
            return new SqlConnection(connString);
        }
    }
}