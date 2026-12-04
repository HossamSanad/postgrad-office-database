using System;
using System.Security.Cryptography;

namespace GUCera1
{
    /// <summary>
    /// Password hashing for the portal. Passwords are hashed here, in the
    /// application, with PBKDF2 (HMAC-SHA256, random 16 byte salt). The
    /// database only ever receives and returns the hash string:
    ///   PBKDF2-SHA256$iterations$salt(base64)$hash(base64)
    /// </summary>
    public static class PasswordHasher
    {
        private const string Prefix = "PBKDF2-SHA256";
        private const int Iterations = 100000;
        private const int SaltBytes = 16;
        private const int HashBytes = 32;

        public static string Hash(string password)
        {
            byte[] salt = new byte[SaltBytes];
            using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
                rng.GetBytes(salt);
            byte[] hash = Derive(password, salt, Iterations, HashBytes);
            return Prefix + "$" + Iterations + "$" + Convert.ToBase64String(salt) + "$" + Convert.ToBase64String(hash);
        }

        /// <summary>
        /// True if the password matches the stored hash string. A stored
        /// value that is not in the format above (for example a plain-text
        /// password from before 2026) never matches.
        /// </summary>
        public static bool Verify(string password, string stored)
        {
            if (password == null || string.IsNullOrEmpty(stored))
                return false;
            string[] parts = stored.Split('$');
            if (parts.Length != 4 || parts[0] != Prefix)
                return false;
            int iterations;
            if (!int.TryParse(parts[1], out iterations) || iterations < 1)
                return false;
            byte[] salt, expected;
            try
            {
                salt = Convert.FromBase64String(parts[2]);
                expected = Convert.FromBase64String(parts[3]);
            }
            catch (FormatException)
            {
                return false;
            }
            byte[] actual = Derive(password, salt, iterations, expected.Length);
            return SameBytes(actual, expected);
        }

        private static byte[] Derive(string password, byte[] salt, int iterations, int length)
        {
            using (Rfc2898DeriveBytes kdf = new Rfc2898DeriveBytes(password, salt, iterations, HashAlgorithmName.SHA256))
                return kdf.GetBytes(length);
        }

        // Compares every byte, so the time taken does not show where the first difference is.
        private static bool SameBytes(byte[] a, byte[] b)
        {
            if (a.Length != b.Length)
                return false;
            int diff = 0;
            for (int i = 0; i < a.Length; i++)
                diff |= a[i] ^ b[i];
            return diff == 0;
        }
    }
}
