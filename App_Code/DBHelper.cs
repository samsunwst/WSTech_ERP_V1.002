using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WhiteServices.ERP.Web.App_Code
{
    /// <summary>
    /// Database helper class for common database operations
    /// </summary>
    public class DBHelper
    {
        private static string ConnectionString
        {
            get
            {
                return ConfigurationManager.ConnectionStrings["ERPConnectionString"].ConnectionString;
            }
        }

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }

        public static DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.CommandType = CommandType.Text;
                    
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        public static int ExecuteNonQuery(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.CommandType = CommandType.Text;
                    
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static object ExecuteScalar(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.CommandType = CommandType.Text;
                    
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    conn.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }

        public static DataTable ExecuteStoredProcedure(string storedProcName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(storedProcName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        public static int ExecuteStoredProcedureNonQuery(string storedProcName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(storedProcName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        #region Common CRUD Operations

        public static DataTable GetAll(string tableName)
        {
            string query = $"SELECT * FROM {tableName} WHERE IsDeleted = 0 ORDER BY CreatedDate DESC";
            return ExecuteQuery(query);
        }

        public static DataTable GetById(string tableName, int id)
        {
            string query = $"SELECT * FROM {tableName} WHERE ID = @ID AND IsDeleted = 0";
            SqlParameter[] parameters = {
                new SqlParameter("@ID", id)
            };
            return ExecuteQuery(query, parameters);
        }

        public static int Insert(string tableName, SqlParameter[] parameters)
        {
            string columns = "";
            string values = "";
            
            foreach (SqlParameter param in parameters)
            {
                columns += param.ParameterName.Replace("@", "") + ", ";
                values += param.ParameterName + ", ";
            }
            
            columns = columns.TrimEnd(',', ' ');
            values = values.TrimEnd(',', ' ');

            string query = $"INSERT INTO {tableName} ({columns}) VALUES ({values}); SELECT SCOPE_IDENTITY();";
            object result = ExecuteScalar(query, parameters);
            return Convert.ToInt32(result);
        }

        public static int Update(string tableName, int id, SqlParameter[] parameters)
        {
            string setClause = "";
            foreach (SqlParameter param in parameters)
            {
                setClause += param.ParameterName.Replace("@", "") + " = " + param.ParameterName + ", ";
            }
            setClause = setClause.TrimEnd(',', ' ');

            string query = $"UPDATE {tableName} SET {setClause} WHERE ID = @ID";
            
            SqlParameter[] allParams = new SqlParameter[parameters.Length + 1];
            parameters.CopyTo(allParams, 0);
            allParams[allParams.Length - 1] = new SqlParameter("@ID", id);

            return ExecuteNonQuery(query, allParams);
        }

        public static int Delete(string tableName, int id)
        {
            // Soft delete
            string query = $"UPDATE {tableName} SET IsDeleted = 1, DeletedDate = GETDATE() WHERE ID = @ID";
            SqlParameter[] parameters = {
                new SqlParameter("@ID", id)
            };
            return ExecuteNonQuery(query, parameters);
        }

        public static int HardDelete(string tableName, int id)
        {
            string query = $"DELETE FROM {tableName} WHERE ID = @ID";
            SqlParameter[] parameters = {
                new SqlParameter("@ID", id)
            };
            return ExecuteNonQuery(query, parameters);
        }

        #endregion
    }
}
