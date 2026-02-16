$payload = @{
    object = "instagram"
    entry = @(
        @{
            id = "17841400000000000"
            time = 1679000000
            messaging = @(
                @{
                    sender = @{ id = "1234567890" }
                    recipient = @{ id = "0987654321" }
                    timestamp = 1679000000
                    message = @{
                        mid = "aWdfbWlkOjE="
                        text = "Hello from PowerShell! This is a test message."
                    }
                }
            )
        }
    )
}

$json = $payload | ConvertTo-Json -Depth 10

Invoke-RestMethod -Uri "http://localhost:5000/api/instagram/webhook" -Method Post -Body $json -ContentType "application/json"
