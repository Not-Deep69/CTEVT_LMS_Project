using System;
using System.Configuration;
using System.IO;
using System.Web;

namespace CTEVT_LMS.BLL
{
    /// <summary>
    /// Handles file upload validation, secure naming, and storage.
    /// Reads settings from Web.config appSettings:
    ///   - AllowedExtensions: comma-separated list of allowed file extensions
    ///   - MaxFileSizeMB: maximum file size in megabytes
    ///   - UploadBasePath: base path for uploads (e.g., ~/Uploads/)
    /// </summary>
    public static class FileHelper
    {
        private static readonly string[] _allowedExtensions;
        private static readonly int _maxFileSizeBytes;
        private static readonly string _uploadBasePath;

        static FileHelper()
        {
            string extensions = ConfigurationManager.AppSettings["AllowedExtensions"] ?? ".pdf,.docx,.pptx,.jpg,.png,.mp4,.c,.zip";
            _allowedExtensions = extensions.ToLower().Split(',');

            int maxMB;
            if (!int.TryParse(ConfigurationManager.AppSettings["MaxFileSizeMB"], out maxMB))
                maxMB = 10;
            _maxFileSizeBytes = maxMB * 1024 * 1024;

            _uploadBasePath = ConfigurationManager.AppSettings["UploadBasePath"] ?? "~/Uploads/";
        }

        /// <summary>
        /// Validates a file upload for extension and size.
        /// Throws ArgumentException if invalid.
        /// </summary>
        public static void Validate(HttpPostedFile file)
        {
            if (file == null || file.ContentLength == 0)
                throw new ArgumentException("No file was uploaded.");

            // Check file size
            if (file.ContentLength > _maxFileSizeBytes)
                throw new ArgumentException($"File size exceeds the maximum limit of {_maxFileSizeBytes / (1024 * 1024)} MB.");

            // Check extension
            string ext = Path.GetExtension(file.FileName).ToLower();
            bool allowed = false;
            foreach (string allowedExt in _allowedExtensions)
            {
                if (ext == allowedExt.Trim())
                {
                    allowed = true;
                    break;
                }
            }

            if (!allowed)
                throw new ArgumentException($"File type '{ext}' is not allowed. Allowed types: {string.Join(", ", _allowedExtensions)}");
        }

        /// <summary>
        /// Saves a file to the specified subfolder with a randomized filename.
        /// Returns the relative path (e.g., ~/Uploads/Submissions/abc123_assignment.pdf).
        /// </summary>
        /// <param name="file">The uploaded file</param>
        /// <param name="subfolder">Subfolder within Uploads (e.g., "Submissions", "Resources")</param>
        /// <returns>Relative path to the saved file</returns>
        public static string SaveFile(HttpPostedFile file, string subfolder)
        {
            Validate(file);

            string ext = Path.GetExtension(file.FileName).ToLower();
            string safeFileName = Guid.NewGuid().ToString("N").Substring(0, 12) + "_" +
                                  SanitizeFileName(Path.GetFileNameWithoutExtension(file.FileName)) + ext;

            string relativePath = _uploadBasePath + subfolder + "/" + safeFileName;
            string physicalPath = HttpContext.Current.Server.MapPath(relativePath);

            // Ensure directory exists
            string directory = Path.GetDirectoryName(physicalPath);
            if (!Directory.Exists(directory))
                Directory.CreateDirectory(directory);

            file.SaveAs(physicalPath);

            return relativePath;
        }

        /// <summary>
        /// Removes unsafe characters from filename.
        /// </summary>
        private static string SanitizeFileName(string fileName)
        {
            if (string.IsNullOrEmpty(fileName)) return "file";

            // Replace spaces and special chars with underscores
            char[] invalid = Path.GetInvalidFileNameChars();
            string safe = fileName;
            foreach (char c in invalid)
                safe = safe.Replace(c, '_');
            safe = safe.Replace(' ', '_');

            // Limit length
            if (safe.Length > 50)
                safe = safe.Substring(0, 50);

            return safe;
        }

        /// <summary>
        /// Gets the physical server path for a relative path.
        /// </summary>
        public static string GetPhysicalPath(string relativePath)
        {
            return HttpContext.Current.Server.MapPath(relativePath);
        }

        /// <summary>
        /// Deletes a file from the server.
        /// </summary>
        public static bool DeleteFile(string relativePath)
        {
            try
            {
                string physicalPath = GetPhysicalPath(relativePath);
                if (File.Exists(physicalPath))
                {
                    File.Delete(physicalPath);
                    return true;
                }
                return false;
            }
            catch
            {
                return false;
            }
        }
    }
}
