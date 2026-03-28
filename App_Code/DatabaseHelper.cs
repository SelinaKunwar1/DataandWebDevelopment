using System;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    /// <summary>
    /// Centralised ADO.NET helper for Oracle database access.
    /// Every method opens, uses and closes its own connection to avoid connection leaks.
    /// </summary>
    public static class DatabaseHelper
    {
        private static string ConnectionString
        {
            get { return ConfigurationManager.ConnectionStrings["OracleConnection"].ConnectionString; }
        }

        /// <summary>Opens a new Oracle connection (caller must dispose).</summary>
        public static OracleConnection GetConnection()
        {
            return new OracleConnection(ConnectionString);
        }

        /// <summary>Executes a SELECT and returns a DataTable.</summary>
        public static DataTable ExecuteQuery(string sql, OracleParameter[] parameters = null)
        {
            using (var conn = GetConnection())
            using (var cmd  = new OracleCommand(sql, conn))
            {
                cmd.BindByName = true;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                var adapter = new OracleDataAdapter(cmd);
                var dt      = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
        }

        /// <summary>Executes INSERT / UPDATE / DELETE and returns rows affected.</summary>
        public static int ExecuteNonQuery(string sql, OracleParameter[] parameters = null)
        {
            using (var conn = GetConnection())
            using (var cmd  = new OracleCommand(sql, conn))
            {
                cmd.BindByName = true;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>Returns the first column of the first row (e.g. COUNT, MAX).</summary>
        public static object ExecuteScalar(string sql, OracleParameter[] parameters = null)
        {
            using (var conn = GetConnection())
            using (var cmd  = new OracleCommand(sql, conn))
            {
                cmd.BindByName = true;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteScalar();
            }
        }

        /// <summary>Gets the next sequence value for named sequence.</summary>
        public static long NextSequenceValue(string sequenceName)
        {
            var result = ExecuteScalar("SELECT " + sequenceName + ".NEXTVAL FROM DUAL");
            return Convert.ToInt64(result);
        }

        // ---- Convenience parameter factories ----

        public static OracleParameter Param(string name, object value)
        {
            return new OracleParameter(name, value ?? DBNull.Value);
        }

        public static OracleParameter ParamInt(string name, object value)
        {
            var p = new OracleParameter(name, OracleDbType.Int32);
            p.Value = (value == null || string.IsNullOrEmpty(value.ToString())) ? (object)DBNull.Value : Convert.ToInt32(value);
            return p;
        }

        public static OracleParameter ParamDate(string name, object value)
        {
            var p = new OracleParameter(name, OracleDbType.Date);
            p.Value = (value == null || string.IsNullOrEmpty(value.ToString())) ? (object)DBNull.Value : Convert.ToDateTime(value);
            return p;
        }

        public static OracleParameter ParamDecimal(string name, object value)
        {
            var p = new OracleParameter(name, OracleDbType.Decimal);
            p.Value = (value == null || string.IsNullOrEmpty(value.ToString())) ? (object)DBNull.Value : Convert.ToDecimal(value);
            return p;
        }

        public static OracleParameter ParamVarchar(string name, string value, int size = 200)
        {
            var p = new OracleParameter(name, OracleDbType.Varchar2, size);
            p.Value = string.IsNullOrEmpty(value) ? (object)DBNull.Value : value;
            return p;
        }

        /// <summary>Tests whether a database connection can be opened.</summary>
        public static bool TestConnection(out string errorMessage)
        {
            errorMessage = null;
            try
            {
                using (var conn = GetConnection())
                    conn.Open();
                return true;
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                return false;
            }
        }
    }
}
