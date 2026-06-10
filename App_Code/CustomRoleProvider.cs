using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;

namespace WhiteServices.ERP.Web.App_Code
{
    /// <summary>
    /// Custom Role Provider for role-based authorization
    /// </summary>
    public class CustomRoleProvider : RoleProvider
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["ERPConnectionString"].ConnectionString;

        #region Required Properties

        public override string ApplicationName { get; set; }

        #endregion

        #region Role Management Methods

        public override void AddUsersToRoles(string[] usernames, string[] roleNames)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    foreach (string username in usernames)
                    {
                        foreach (string roleName in roleNames)
                        {
                            string query = @"IF NOT EXISTS (SELECT 1 FROM UserRoles ur 
                                                              INNER JOIN Users u ON ur.UserID = u.UserID 
                                                              INNER JOIN Roles r ON ur.RoleID = r.RoleID 
                                                              WHERE u.Username = @Username AND r.RoleName = @RoleName)
                                            BEGIN
                                                INSERT INTO UserRoles (UserID, RoleID, CreatedDate)
                                                SELECT u.UserID, r.RoleID, GETDATE()
                                                FROM Users u, Roles r
                                                WHERE u.Username = @Username AND r.RoleName = @RoleName
                                            END";

                            SqlCommand cmd = new SqlCommand(query, conn, transaction);
                            cmd.Parameters.AddWithValue("@Username", username);
                            cmd.Parameters.AddWithValue("@RoleName", roleName);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }

        public override void CreateRole(string roleName)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Roles (RoleName, CreatedDate, IsDeleted) VALUES (@RoleName, GETDATE(), 0)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@RoleName", roleName);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public override bool DeleteRole(string roleName, bool throwOnPopulatedRole)
        {
            if (throwOnPopulatedRole && GetUsersInRole(roleName).Length > 0)
            {
                throw new InvalidOperationException("Cannot delete role while it has users assigned.");
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE Roles SET IsDeleted = 1, DeletedDate = GETDATE() WHERE RoleName = @RoleName";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@RoleName", roleName);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            return true;
        }

        public override string[] FindRoles(string roleNameToMatch)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT RoleName FROM Roles WHERE RoleName LIKE @RoleName AND IsDeleted = 0";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@RoleName", "%" + roleNameToMatch + "%");

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                System.Collections.Generic.List<string> roles = new System.Collections.Generic.List<string>();
                while (reader.Read())
                {
                    roles.Add(reader["RoleName"].ToString());
                }

                return roles.ToArray();
            }
        }

        public override string[] GetAllRoles()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT RoleName FROM Roles WHERE IsDeleted = 0 ORDER BY RoleName";
                SqlCommand cmd = new SqlCommand(query, conn);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                System.Collections.Generic.List<string> roles = new System.Collections.Generic.List<string>();
                while (reader.Read())
                {
                    roles.Add(reader["RoleName"].ToString());
                }

                return roles.ToArray();
            }
        }

        public override string[] GetRolesForUser(string username)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT r.RoleName FROM Roles r
                                INNER JOIN UserRoles ur ON r.RoleID = ur.RoleID
                                INNER JOIN Users u ON ur.UserID = u.UserID
                                WHERE u.Username = @Username AND r.IsDeleted = 0 AND u.IsDeleted = 0";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Username", username);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                System.Collections.Generic.List<string> roles = new System.Collections.Generic.List<string>();
                while (reader.Read())
                {
                    roles.Add(reader["RoleName"].ToString());
                }

                return roles.ToArray();
            }
        }

        public override string[] GetUsersInRole(string roleName)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT u.Username FROM Users u
                                INNER JOIN UserRoles ur ON u.UserID = ur.UserID
                                INNER JOIN Roles r ON ur.RoleID = r.RoleID
                                WHERE r.RoleName = @RoleName AND r.IsDeleted = 0 AND u.IsDeleted = 0";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@RoleName", roleName);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                System.Collections.Generic.List<string> users = new System.Collections.Generic.List<string>();
                while (reader.Read())
                {
                    users.Add(reader["Username"].ToString());
                }

                return users.ToArray();
            }
        }

        public override bool IsUserInRole(string username, string roleName)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT COUNT(*) FROM UserRoles ur
                                INNER JOIN Users u ON ur.UserID = u.UserID
                                INNER JOIN Roles r ON ur.RoleID = r.RoleID
                                WHERE u.Username = @Username AND r.RoleName = @RoleName 
                                AND r.IsDeleted = 0 AND u.IsDeleted = 0";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@RoleName", roleName);

                conn.Open();
                int count = (int)cmd.ExecuteScalar();

                return count > 0;
            }
        }

        public override void RemoveUsersFromRoles(string[] usernames, string[] roleNames)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    foreach (string username in usernames)
                    {
                        foreach (string roleName in roleNames)
                        {
                            string query = @"DELETE ur FROM UserRoles ur
                                            INNER JOIN Users u ON ur.UserID = u.UserID
                                            INNER JOIN Roles r ON ur.RoleID = r.RoleID
                                            WHERE u.Username = @Username AND r.RoleName = @RoleName";

                            SqlCommand cmd = new SqlCommand(query, conn, transaction);
                            cmd.Parameters.AddWithValue("@Username", username);
                            cmd.Parameters.AddWithValue("@RoleName", roleName);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }

        public override bool RoleExists(string roleName)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Roles WHERE RoleName = @RoleName AND IsDeleted = 0";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@RoleName", roleName);

                conn.Open();
                int count = (int)cmd.ExecuteScalar();

                return count > 0;
            }
        }

        #endregion

        #region Not Implemented Methods

        public override string[] GetAllUsers()
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
