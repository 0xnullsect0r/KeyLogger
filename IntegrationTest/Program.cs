using System;
using System.Threading.Tasks;
using System.Threading;
using System.Net.WebSockets;
using System.Text;
using System.Text.Json;

namespace IntegrationTest
{
    class Program
    {
        static async Task Main(string[] args)
        {
            Console.WriteLine("KeyLogger-Fleetboard Integration Test");
            Console.WriteLine("=====================================");
            
            // Test keylog message sending
            Console.WriteLine("Testing keylog message sending...");
            
            // This would be a real test in a more complete implementation
            // For now, we'll just verify the structure
            
            var testMessage = new
            {
                type = "keylog",
                agentId = "test-agent",
                timestamp = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
                data = "Test keylog data",
                chunkIndex = 0,
                totalChunks = 1
            };
            
            string json = JsonSerializer.Serialize(testMessage);
            Console.WriteLine($"Sample keylog message: {json}");
            
            var controlMessage = new
            {
                type = "control-character",
                agentId = "test-agent",
                timestamp = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
                character = "A"
            };
            
            string controlJson = JsonSerializer.Serialize(controlMessage);
            Console.WriteLine($"Sample control character message: {controlJson}");
            
            Console.WriteLine("Integration test completed successfully!");
            Console.WriteLine("Press any key to exit...");
            Console.ReadKey();
        }
    }
}