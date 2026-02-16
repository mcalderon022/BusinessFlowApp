using BusinessFlowApp.Api.Models;

namespace BusinessFlowApp.Api.Repositories;

public interface IWorkItemRepository
{
    Task<IEnumerable<WorkItem>> GetAllAsync();
    Task<WorkItem?> GetByIdAsync(int id);
    Task<int> CreateAsync(WorkItem workItem);
    Task UpdateAsync(WorkItem workItem);
    Task DeleteAsync(int id);
}
