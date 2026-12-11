$url = "https://api-live.euroleague.net/swagger/v3/swagger.json"

try {
    $response = Invoke-WebRequest -Uri $url -UseBasicParsing -ErrorAction Stop

    if ($response.StatusCode -ne 200) {
        throw "Expected status 200; received $($response.StatusCode)."
    }

    $body = $response.Content | ConvertFrom-Json -ErrorAction Stop

    if ($body.info.title -ne "Competition Engine") {
        throw "Unexpected API documentation title: $($body.info.title)"
    }

    Write-Output "PASS: API documentation returned the expected response."
}
catch {
    Write-Error "FAIL: $($_.Exception.Message)"
    exit 1
}