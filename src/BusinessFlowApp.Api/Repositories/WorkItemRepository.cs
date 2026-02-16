using System.Data;
using BusinessFlowApp.Api.Models;
using Dapper;
using MySqlConnector;

namespace BusinessFlowApp.Api.Repositories;

public class WorkItemRepository : IWorkItemRepository
{
    private readonly string _connectionString;

    public WorkItemRepository(IConfiguration configuration)
    {
        _connectionString = configuration.GetConnectionString("DefaultConnection")!;
    }

    private IDbConnection CreateConnection() => new MySqlConnection(_connectionString);

    public async Task<IEnumerable<WorkItem>> GetAllAsync()
    {
        using var connection = CreateConnection();
        return await connection.QueryAsync<WorkItem>("SELECT * FROM WorkItems");
    }

    public async Task<WorkItem?> GetByIdAsync(int id)
    {
        using var connection = CreateConnection();
        return await connection.QuerySingleOrDefaultAsync<WorkItem>("SELECT * FROM WorkItems WHERE Id = @Id", new { Id = id });
    }

    public async Task<int> CreateAsync(WorkItem workItem)
    {
        using var connection = CreateConnection();
        var sql = "INSERT INTO WorkItems (Title, Description, Status, AssignedUserId) VALUES (@Title, @Description, @Status, @AssignedUserId); SELECT CAST(LAST_INSERT_ID() as int);";
        return await connection.QuerySingleAsync<int>(sql, workItem);
    }

    public async Task UpdateAsync(WorkItem workItem)
    {
        using var connection = CreateConnection();
        var sql = "UPDATE WorkItems SET Title = @Title, Description = @Description, Status = @Status, AssignedUserId = @AssignedUserId WHERE Id = @Id";
        await connection.ExecuteAsync(sql, workItem);
    }

    public async Task DeleteAsync(int id)
    {
        using var connection = CreateConnection();
        var sql = "DELETE FROM WorkItems WHERE Id = @Id";
        await connection.ExecuteAsync(sql, new { Id = id });
    }
}
