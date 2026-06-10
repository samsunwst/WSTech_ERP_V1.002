using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;

namespace WhiteServices.ERP.Web.App_Code
{
    /// <summary>
    /// Custom Membership Provider for user authentication
    /// </summary>
    public class CustomMembershipProvider : MembershipProvider
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["ERPConnectionString"].ConnectionString;

        #region Required Properties

        public override string ApplicationName { get; set; }
        public override bool EnablePasswordRetrieval => false;
        public override bool EnablePasswordReset => true;
        public override bool RequiresQuestionAndAnswer => false;
        public override bool RequiresUniqueEmail => true;
        public override MembershipPasswordFormat PasswordFormat => MembershipPasswordFormat.Hashed;
        public override int MaxInvalidPasswordAttempts => 5;
        public override int PasswordAttemptWindow => 10;
        public override int MinRequiredPasswordLength => 6;
        public override int MinRequiredNonAlphanumericCharacters => 0;
        public override string PasswordStrengthRegularExpression => "";

        #endregion

        #region Authentication Methods

        public override bool ValidateUser(string username, string password)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT UserID, PasswordHash, Salt, IsActive FROM Users WHERE Username = @Username AND IsDeleted = 0";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Username", username);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        bool isActive = reader.GetBoolean(reader.GetOrdinal("IsActive"));
                        if (!isActive)
                        {
                            return false;
                        }

                        string storedHash = reader.GetString(reader.GetOrdinal("PasswordHash"));
                        string salt = reader.GetString(reader.GetOrdinal("Salt"));

                        string inputHash = HashPassword(password + salt);

                        if (inputHash == storedHash)
                        {
                            // Update last login time
                            UpdateLastLogin((int)reader["UserID"]);
                            return true;
                        }
                    }

                    return false;
                }
            }
            catch
            {
                return false;
            }
        }

        public override MembershipUser CreateUser(string username, string password, string email, 
            string passwordQuestion, string passwordAnswer, bool isApproved, object providerUserKey, 
            out MembershipCreateStatus status)
        {
            try
            {
                // Check if user already exists
                MembershipUser existingUser = GetUser(username, false);
                if (existingUser != null)
                {
                    status = MembershipCreateStatus.DuplicateUserName;
                    return null;
                }

                // Generate salt
                string salt = GenerateSalt();
                string hashedPassword = HashPassword(password + salt);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Users (Username, PasswordHash, Salt, Email, IsActive, CreatedDate, IsDeleted) 
                                    VALUES (@Username, @PasswordHash, @Salt, @Email, @IsActive, GETDATE(), 0); 
                                    SELECT SCOPE_IDENTITY();";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                    cmd.Parameters.AddWithValue("@Salt", salt);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@IsActive", isApproved ? 1 : 0);

                    conn.Open();
                    int userID = Convert.ToInt32(cmd.ExecuteScalar());

                    status = MembershipCreateStatus.Success;
                    return GetUser(username, false);
                }
            }
            catch (Exception ex)
            {
                status = MembershipCreateStatus.ProviderError;
                return null;
            }
        }

        public override MembershipUser GetUser(string username, bool userIsOnline)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Users WHERE Username = @Username AND IsDeleted = 0";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Username", username);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        return new MembershipUser(
                            this.Name,
                            reader["Username"].ToString(),
                            reader["UserID"],
                            reader["Email"].ToString(),
                            "",
                            "",
                            true,
                            false,
                            Convert.ToDateTime(reader["CreatedDate"]),
                            Convert.ToDateTime(reader["LastLoginDate"]),
                            DateTime.Now,
                            DateTime.Now,
                            ""
                        );
                    }

                    return null;
                }
            }
            catch
            {
                return null;
            }
        }

        public override bool ChangePassword(string username, string oldPassword, string newPassword)
        {
            if (!ValidateUser(username, oldPassword))
            {
                return false;
            }

            try
            {
                string salt = GenerateSalt();
                string hashedPassword = HashPassword(newPassword + salt);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Users SET PasswordHash = @PasswordHash, Salt = @Salt, ModifiedDate = GETDATE() WHERE Username = @Username";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                    cmd.Parameters.AddWithValue("@Salt", salt);
                    cmd.Parameters.AddWithValue("@Username", username);

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    return rowsAffected > 0;
                }
            }
            catch
            {
                return false;
            }
        }

        public override bool ResetPassword(string username, string passwordAnswer, string newPassword)
        {
            try
            {
                string salt = GenerateSalt();
                string hashedPassword = HashPassword(newPassword + salt);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Users SET PasswordHash = @PasswordHash, Salt = @Salt, ModifiedDate = GETDATE() WHERE Username = @Username";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                    cmd.Parameters.AddWithValue("@Salt", salt);
                    cmd.Parameters.AddWithValue("@Username", username);

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    return rowsAffected > 0;
                }
            }
            catch
            {
                return false;
            }
        }

        #endregion

        #region Helper Methods

        private string GenerateSalt()
        {
            byte[] data = new byte[32];
            using (var rng = new System.Security.Cryptography.RNGCryptoServiceProvider())
            {
                rng.GetBytes(data);
            }
            return Convert.ToBase64String(data);
        }

        private string HashPassword(string password)
        {
            using (var sha256 = System.Security.Cryptography.SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                foreach (byte b in bytes)
                {
                    builder.Append(b.ToString("x2"));
                }
                return builder.ToString();
            }
        }

        private void UpdateLastLogin(int userID)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Users SET LastLoginDate = GETDATE() WHERE UserID = @UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userID);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch
            {
                // Log error but don't fail login
            }
        }

        #endregion

        #region Not Implemented Methods

        public override bool ChangePasswordQuestionAndAnswer(string username, string password, string newPasswordQuestion, string newPasswordAnswer)
        {
            throw new NotImplementedException();
        }

        public override string GetPassword(string username, string answer)
        {
            throw new NotSupportedException();
        }

        public override string ResetPassword(string username, string answer)
        {
            throw new NotImplementedException();
        }

        public override void UpdateUser(MembershipUser user)
        {
            throw new NotImplementedException();
        }

        public override bool DeleteUser(string username, bool deleteAllRelatedData)
        {
            throw new NotImplementedException();
        }

        public override MembershipUserCollection GetAllUsers(int pageIndex, int pageSize, out int totalRecords)
        {
            throw new NotImplementedException();
        }

        public override int GetNumberOfUsersOnline()
        {
            throw new NotImplementedException();
        }

        public override MembershipUserCollection FindUsersByName(string usernameToMatch, int pageIndex, int pageSize, out int totalRecords)
        {
            throw new NotImplementedException();
        }

        public override MembershipUserCollection FindUsersByEmail(string emailToMatch, int pageIndex, int pageSize, out int totalRecords)
        {
            throw new NotImplementedException();
        }

        public override bool UnlockUser(string userName)
        {
            throw new NotImplementedException();
        }

        public override MembershipUser GetUser(object providerUserKey, bool userIsOnline)
        {
            throw new NotImplementedException();
        }

        #endregion
    }
}
