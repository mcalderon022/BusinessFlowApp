using System.Data;
using BusinessFlowApp.Api.Models;
using Dapper;
using MySqlConnector;

namespace BusinessFlowApp.Api.Repositories;

public class MessageRepository : IMessageRepository
{
    private readonly string _connectionString;

    public MessageRepository(IConfiguration configuration)
    {
        _connectionString = configuration.GetConnectionString("DefaultConnection")!;
    }

    private IDbConnection CreateConnection() => new MySqlConnection(_connectionString);

    public async Task<IEnumerable<Message>> GetAllAsync()
    {
        using var connection = CreateConnection();
        return await connection.QueryAsync<Message>("SELECT * FROM Messages ORDER BY ReceivedAt DESC");
    }

    public async Task<int> CreateAsync(Message message)
    {
        using var connection = CreateConnection();
        var sql = "INSERT INTO Messages (InstagramId, SenderId, Content) VALUES (@InstagramId, @SenderId, @Content); SELECT CAST(LAST_INSERT_ID() as int);";
        return await connection.QuerySingleAsync<int>(sql, message);
    }
}
