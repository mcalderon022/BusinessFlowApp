using BusinessFlowApp.Api.Models;
using BusinessFlowApp.Api.Repositories;
using Microsoft.AspNetCore.Mvc;

namespace BusinessFlowApp.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class WorkItemsController : ControllerBase
{
    private readonly IWorkItemRepository _workItemRepository;

    public WorkItemsController(IWorkItemRepository workItemRepository)
    {
        _workItemRepository = workItemRepository;
    }

    [HttpGet]
    public async Task<IActionResult> GetAll()
    {
        var workItems = await _workItemRepository.GetAllAsync();
        return Ok(workItems);
    }

    [HttpGet("{id}")]
    public async Task<IActionResult> GetById(int id)
    {
        var workItem = await _workItemRepository.GetByIdAsync(id);
        if (workItem == null) return NotFound();
        return Ok(workItem);
    }

    [HttpPost]
    public async Task<IActionResult> Create(WorkItem workItem)
    {
        var id = await _workItemRepository.CreateAsync(workItem);
        workItem.Id = id;
        return CreatedAtAction(nameof(GetById), new { id = workItem.Id }, workItem);
    }

    [HttpPut("{id}")]
    public async Task<IActionResult> Update(int id, WorkItem workItem)
    {
        if (id != workItem.Id) return BadRequest();
        await _workItemRepository.UpdateAsync(workItem);
        return NoContent();
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> Delete(int id)
    {
        await _workItemRepository.DeleteAsync(id);
        return NoContent();
    }
}
