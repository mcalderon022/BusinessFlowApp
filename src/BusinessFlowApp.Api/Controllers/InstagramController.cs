using BusinessFlowApp.Api.Models;
using BusinessFlowApp.Api.Repositories;
using Microsoft.AspNetCore.Mvc;
using System.Text.Json.Serialization;

namespace BusinessFlowApp.Api.Controllers;

[ApiController]
[Route("api/instagram")]
public class InstagramController : ControllerBase
{
    private readonly IMessageRepository _messageRepository;
    private readonly ILogger<InstagramController> _logger;

    public InstagramController(IMessageRepository messageRepository, ILogger<InstagramController> logger)
    {
        _messageRepository = messageRepository;
        _logger = logger;
    }

    [HttpGet("messages")]
    public async Task<IActionResult> GetMessages()
    {
        var messages = await _messageRepository.GetAllAsync();
        return Ok(messages);
    }

    [HttpGet("webhook")]
    public IActionResult VerifyWebhook([FromQuery(Name = "hub.mode")] string mode,
                                       [FromQuery(Name = "hub.verify_token")] string token,
                                       [FromQuery(Name = "hub.challenge")] string challenge)
    {
        // In a real app, verify the token matches your configured verification token
        if (mode == "subscribe" && !string.IsNullOrEmpty(challenge))
        {
            return Ok(int.Parse(challenge));
        }
        return BadRequest();
    }

    [HttpPost("webhook")]
    public async Task<IActionResult> ReceiveWebhook([FromBody] InstagramWebhookPayload payload)
    {
        try 
        {
            if (payload?.Entry != null)
            {
                foreach (var entry in payload.Entry)
                {
                    if (entry.Messaging != null)
                    {
                        foreach (var messagingEvent in entry.Messaging)
                        {
                            if (messagingEvent.Message != null)
                            {
                                var newMessage = new Message
                                {
                                    InstagramId = entry.Id,
                                    SenderId = messagingEvent.Sender?.Id ?? "Unknown",
                                    Content = messagingEvent.Message.Text ?? "[No Text]",
                                };
                                await _messageRepository.CreateAsync(newMessage);
                                _logger.LogInformation($"Received message from {newMessage.SenderId}: {newMessage.Content}");
                            }
                        }
                    }
                }
            }
            return Ok();
        } 
        catch (Exception ex) 
        {
            _logger.LogError(ex, "Error processing Instagram webhook");
            return StatusCode(500);
        }
    }
}

// DTO Classes for binding
public class InstagramWebhookPayload
{
    [JsonPropertyName("object")]
    public string Object { get; set; } = string.Empty;
    [JsonPropertyName("entry")]
    public List<InstagramEntry> Entry { get; set; } = new();
}

public class InstagramEntry
{
    [JsonPropertyName("id")]
    public string Id { get; set; } = string.Empty;
    [JsonPropertyName("messaging")]
    public List<InstagramMessaging> Messaging { get; set; } = new();
}

public class InstagramMessaging
{
    [JsonPropertyName("sender")]
    public InstagramUser? Sender { get; set; }
    [JsonPropertyName("message")]
    public InstagramMessageContent? Message { get; set; }
}

public class InstagramUser
{
    [JsonPropertyName("id")]
    public string Id { get; set; } = string.Empty;
}

public class InstagramMessageContent
{
    [JsonPropertyName("text")]
    public string Text { get; set; } = string.Empty;
    [JsonPropertyName("mid")]
    public string Mid { get; set; } = string.Empty;
}
