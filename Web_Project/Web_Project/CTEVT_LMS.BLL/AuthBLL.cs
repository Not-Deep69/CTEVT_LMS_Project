using System;
using System.Security.Cryptography;
using System.Text;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{

    /// Handles authentication: registration, login, password hashing.
    /// Password algorithm: SHA256 over UTF-8 bytes of (password + salt) → lowercase hex string.
    /// This matches the HASHBYTES approach used in the SQL seed data.

    public class AuthBLL
    {
        private readonly UserDAL _userDAL = new UserDAL();

        /// Registers a new user. Returns the new UserID, or -1 if email already exists.

        public int Register(string name, string email, string password, int roleID)
        {
            // Validate inputs
            if (string.IsNullOrWhiteSpace(name) || string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                throw new ArgumentException("Name, email, and password are required.");

            if (password.Length < 6)
                throw new ArgumentException("Password must be at least 6 characters long.");

            // Check for duplicate email
            if (_userDAL.EmailExists(email))
                return -1;

            // Generate salt and hash
            string salt = GenerateSalt();
            string hash = HashPassword(password, salt);

            // Create user
            User user = new User
            {
                RoleID = roleID,
                Name = name.Trim(),
                Email = email.Trim().ToLower(),
                PasswordHash = hash,
                PasswordSalt = salt,
                Status = true
            };

            return _userDAL.Insert(user);
        }

      
        /// Authenticates a user. Returns the User if credentials are valid, null otherwise.
     
        public User Login(string email, string password)
        {
            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                return null;

            User user = _userDAL.GetByEmail(email.Trim().ToLower());

            if (user == null)
                return null;

            // Check if account is active
            if (!user.Status)
                return null;

            // Verify password
            string computedHash = HashPassword(password, user.PasswordSalt);
            if (computedHash != user.PasswordHash)
                return null;

            return user;
        }

       
        /// Changes a user's password.
     
        public bool ChangePassword(int userID, string oldPassword, string newPassword)
        {
            User user = _userDAL.GetByID(userID);
            if (user == null) return false;

            // Verify old password
            string oldHash = HashPassword(oldPassword, user.PasswordSalt);
            if (oldHash != user.PasswordHash)
                return false;

            // Generate new salt and hash
            string newSalt = GenerateSalt();
            string newHash = HashPassword(newPassword, newSalt);

            _userDAL.UpdatePassword(userID, newHash, newSalt);
            return true;
        }

     
        /// Generates a random 32-character ASCII salt.
        /// Uses only alphanumeric characters to ensure consistent
        /// encoding between SQL Server VARCHAR and C# UTF-8.

        private string GenerateSalt()
        {
            const string chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            byte[] randomBytes = new byte[32];
            using (RNGCryptoServiceProvider rng = new RNGCryptoServiceProvider())
            {
                rng.GetBytes(randomBytes);
            }

            StringBuilder salt = new StringBuilder(32);
            foreach (byte b in randomBytes)
            {
                salt.Append(chars[b % chars.Length]);
            }
            return salt.ToString();
        }

        /// Hashes password + salt using SHA-256.
        /// Returns lowercase hex string (64 characters).
        /// Compatible with SQL Server: LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST((password + salt) AS VARCHAR(MAX))), 2))

        private string HashPassword(string password, string salt)
        {
            string combined = password + salt;
            byte[] inputBytes = Encoding.UTF8.GetBytes(combined);

            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] hashBytes = sha256.ComputeHash(inputBytes);
                return BitConverter.ToString(hashBytes).Replace("-", "").ToLowerInvariant();
            }
        }
    }
}
