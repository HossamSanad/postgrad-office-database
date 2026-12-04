using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GUCera1
{
    /// <summary>
    /// The one place that talks to SQL Server. Every call is a stored
    /// procedure with typed parameters. No page builds SQL text.
    /// </summary>
    public static class Db
    {
        public const string ConnectionName = "PostGradOffice";

        /// <summary>
        /// The connection string from Web.config. The environment variable
        /// POSTGRAD_CONNECTION_STRING overrides it, so a container can be
        /// configured without editing the file.
        /// </summary>
        public static string ConnectionString
        {
            get
            {
                string fromEnvironment = Environment.GetEnvironmentVariable("POSTGRAD_CONNECTION_STRING");
                if (!string.IsNullOrEmpty(fromEnvironment))
                    return fromEnvironment;
                return ConfigurationManager.ConnectionStrings[ConnectionName].ConnectionString;
            }
        }

        /// <summary>Input parameter. A null value is sent as SQL NULL.</summary>
        public static SqlParameter In(string name, SqlDbType type, object value)
        {
            SqlParameter p = new SqlParameter(name, type);
            p.Value = value ?? DBNull.Value;
            return p;
        }

        /// <summary>Decimal input parameter with an explicit precision and scale.</summary>
        public static SqlParameter InDecimal(string name, decimal value, byte precision, byte scale)
        {
            SqlParameter p = new SqlParameter(name, SqlDbType.Decimal);
            p.Precision = precision;
            p.Scale = scale;
            p.Value = value;
            return p;
        }

        /// <summary>Output parameter. Read its Value after Execute.</summary>
        public static SqlParameter Out(string name, SqlDbType type)
        {
            SqlParameter p = new SqlParameter(name, type);
            p.Direction = ParameterDirection.Output;
            return p;
        }

        /// <summary>Runs a procedure and returns its first result set.</summary>
        public static DataTable Query(string procedure, params SqlParameter[] parameters)
        {
            DataTable table = new DataTable();
            using (SqlConnection conn = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = NewCommand(conn, procedure, parameters))
            {
                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    // A procedure whose "if" did not run returns no result set at all.
                    if (reader.FieldCount > 0)
                        table.Load(reader);
                }
            }
            return table;
        }

        /// <summary>
        /// Runs a procedure and returns the number of rows it changed.
        /// Zero or less means the procedure did nothing.
        /// </summary>
        public static int Execute(string procedure, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = NewCommand(conn, procedure, parameters))
            {
                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Gives the columns of a result new names, by position. Several
        /// procedures return captions with spaces and line breaks as column
        /// names, which are awkward to bind to.
        /// </summary>
        public static DataTable Rename(DataTable table, params string[] names)
        {
            for (int i = 0; i < names.Length && i < table.Columns.Count; i++)
                table.Columns[i].ColumnName = "__" + i;
            for (int i = 0; i < names.Length && i < table.Columns.Count; i++)
                table.Columns[i].ColumnName = names[i];
            return table;
        }

        private static SqlCommand NewCommand(SqlConnection conn, string procedure, SqlParameter[] parameters)
        {
            SqlCommand cmd = new SqlCommand(procedure, conn);
            cmd.CommandType = CommandType.StoredProcedure;
            if (parameters != null)
                cmd.Parameters.AddRange(parameters);
            return cmd;
        }
    }
}
