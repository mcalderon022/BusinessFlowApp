using BusinessFlowApp.Api.Models;

namespace BusinessFlowApp.Api.Repositories;

public interface IMessageRepository
{
    Task<IEnumerable<Message>> GetAllAsync();
    Task<int> CreateAsync(Message message);
}
