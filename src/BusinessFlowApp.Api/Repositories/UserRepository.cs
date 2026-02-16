using System.Data;
using BusinessFlowApp.Api.Models;
using Dapper;
using MySqlConnector;

namespace BusinessFlowApp.Api.Repositories;

public class UserRepository : IUserRepository
{
    private readonly string _connectionString;

    public UserRepository(IConfiguration configuration)
    {
        _connectionString = configuration.GetConnectionString("DefaultConnection")!;
    }

    private IDbConnection CreateConnection() => new MySqlConnection(_connectionString);

    public async Task<IEnumerable<User>> GetAllAsync()
    {
        using var connection = CreateConnection();
        return await connection.QueryAsync<User>("SELECT * FROM Users");
    }

    public async Task<User?> GetByIdAsync(int id)
    {
        using var connection = CreateConnection();
        return await connection.QuerySingleOrDefaultAsync<User>("SELECT * FROM Users WHERE Id = @Id", new { Id = id });
    }

    public async Task<int> CreateAsync(User user)
    {
        using var connection = CreateConnection();
        var sql = "INSERT INTO Users (Name, Email, Role) VALUES (@Name, @Email, @Role); SELECT CAST(LAST_INSERT_ID() as int);";
        return await connection.QuerySingleAsync<int>(sql, user);
    }

    public async Task UpdateAsync(User user)
    {
        using var connection = CreateConnection();
        var sql = "UPDATE Users SET Name = @Name, Email = @Email, Role = @Role WHERE Id = @Id";
        await connection.ExecuteAsync(sql, user);
    }

    public async Task DeleteAsync(int id)
    {
        using var connection = CreateConnection();
        var sql = "DELETE FROM Users WHERE Id = @Id";
        await connection.ExecuteAsync(sql, new { Id = id });
    }
}
