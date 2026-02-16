namespace BusinessFlowApp.Api.Models;

public class Message
{
    public int Id { get; set; }
    public string InstagramId { get; set; } = string.Empty;
    public string SenderId { get; set; } = string.Empty;
    public string Content { get; set; } = string.Empty;
    public DateTime ReceivedAt { get; set; }
}
