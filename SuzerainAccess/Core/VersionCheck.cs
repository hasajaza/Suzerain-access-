using System;
using System.IO;
using System.Security.Cryptography;
using System.Threading.Tasks;

namespace SuzerainAccess.Core
{
    /// <summary>
    /// Verifies that the installed GameAssembly.dll / global-metadata.dat are byte-identical to the files
    /// this mod was built and verified against. Every class, field and method the mod uses was checked
    /// against that exact build. Hashing runs on a background thread so startup is not delayed.
    /// </summary>
    internal static class VersionCheck
    {
        /// <summary>MD5 of the GameAssembly.dll of the build this mod was verified against (Suzerain 4.0.0).</summary>
        public const string ExpectedGameAssemblyMd5 = "6929ee5643e68c87818fcdd538d0d237";
        /// <summary>MD5 of the matching global-metadata.dat (Suzerain 4.0.0). Empty would mean "not recorded":
        /// the file is then hashed for the log but not compared.</summary>
        public const string ExpectedMetadataMd5 = "0e1eef9fcd52cf32327f0bc4c30cd104";

        public enum Result { Pending, Match, Mismatch, Unknown }

        private static volatile Result _result = Result.Pending;
        private static volatile string _details = "";

        public static Result Status => _result;
        public static string Details => _details;

        public static void Start(string gameRoot)
        {
            Task.Run(() =>
            {
                try
                {
                    string asm = Path.Combine(gameRoot, "GameAssembly.dll");
                    if (!File.Exists(asm))
                    {
                        _details = "GameAssembly.dll not found at " + asm;
                        _result = Result.Unknown;
                        return;
                    }

                    // Unity names the data folder "<ExeName>_Data"; find it instead of assuming the name.
                    string meta = null;
                    foreach (var dir in Directory.GetDirectories(gameRoot, "*_Data"))
                    {
                        string candidate = Path.Combine(dir, "il2cpp_data", "Metadata", "global-metadata.dat");
                        if (File.Exists(candidate)) { meta = candidate; break; }
                    }

                    string asmHash = Md5(asm);
                    string metaHash = meta != null ? Md5(meta) : null;
                    bool asmOk = string.Equals(asmHash, ExpectedGameAssemblyMd5, StringComparison.OrdinalIgnoreCase);
                    bool metaOk = metaHash == null || ExpectedMetadataMd5.Length == 0 ||
                                  string.Equals(metaHash, ExpectedMetadataMd5, StringComparison.OrdinalIgnoreCase);
                    _details = $"GameAssembly.dll MD5 {asmHash} (expected {ExpectedGameAssemblyMd5}); " +
                               (metaHash == null
                                   ? "global-metadata.dat not found"
                                   : $"global-metadata.dat MD5 {metaHash}" +
                                     (ExpectedMetadataMd5.Length == 0 ? " (not recorded, so not compared)" : $" (expected {ExpectedMetadataMd5})"));
                    _result = asmOk && metaOk ? Result.Match : Result.Mismatch;
                }
                catch (Exception ex)
                {
                    _details = "Hash check failed: " + ex.Message;
                    _result = Result.Unknown;
                }
            });
        }

        private static string Md5(string path)
        {
            using var md5 = MD5.Create();
            using var fs = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite, 1 << 20);
            return BitConverter.ToString(md5.ComputeHash(fs)).Replace("-", "").ToLowerInvariant();
        }
    }
}
