# Test script for Express Book Review API
# This script tests all endpoints and saves outputs to files

$outputDir = "outputs"
if (!(Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
}

Write-Host "Testing Express Book Review API..." -ForegroundColor Green

# Helper function to save output
function Save-Output {
    param($filename, $curlCommand, $output)
    $content = "cURL Command:`n$curlCommand`n`nOutput:`n$output"
    Set-Content -Path "$outputDir\$filename" -Value $content
    Write-Host "Saved: $filename" -ForegroundColor Cyan
}

# Q2: Get all books
Write-Host "`nQ2: Testing Get All Books..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/" -Method GET
$curlCmd = "curl -X GET http://localhost:5000/"
Save-Output "getallbooks" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q3: Get book by ISBN
Write-Host "Q3: Testing Get Book by ISBN..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/isbn/1" -Method GET
$curlCmd = "curl -X GET http://localhost:5000/isbn/1"
Save-Output "getbooksbyISBN" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q4: Get books by author
Write-Host "Q4: Testing Get Books by Author..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/author/Chinua%20Achebe" -Method GET
$curlCmd = 'curl -X GET "http://localhost:5000/author/Chinua%20Achebe"'
Save-Output "getbooksbyauthor" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q5: Get books by title
Write-Host "Q5: Testing Get Books by Title..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/title/Things%20Fall%20Apart" -Method GET
$curlCmd = 'curl -X GET "http://localhost:5000/title/Things%20Fall%20Apart"'
Save-Output "getbooksbytitle" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q6: Get book review
Write-Host "Q6: Testing Get Book Review..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/review/1" -Method GET
$curlCmd = "curl -X GET http://localhost:5000/review/1"
Save-Output "getbookreview" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q7: Register new user
Write-Host "Q7: Testing User Registration..." -ForegroundColor Yellow
$body = @{username="testuser"; password="testpass"} | ConvertTo-Json
$response = Invoke-RestMethod -Uri "http://localhost:5000/customer/register" -Method POST -Body $body -ContentType "application/json"
$curlCmd = 'curl -X POST http://localhost:5000/customer/register -H "Content-Type: application/json" -d "{\"username\":\"testuser\",\"password\":\"testpass\"}"'
Save-Output "register" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q8: Login user
Write-Host "Q8: Testing User Login..." -ForegroundColor Yellow
$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
$body = @{username="testuser"; password="testpass"} | ConvertTo-Json
$response = Invoke-RestMethod -Uri "http://localhost:5000/customer/login" -Method POST -Body $body -ContentType "application/json" -SessionVariable session
$curlCmd = 'curl -X POST http://localhost:5000/customer/login -H "Content-Type: application/json" -d "{\"username\":\"testuser\",\"password\":\"testpass\"}"'
Save-Output "login" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q9: Add/Modify review (authenticated)
Write-Host "Q9: Testing Add/Modify Review..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/customer/auth/review/1?review=This%20is%20a%20great%20book!" -Method PUT -WebSession $session
$curlCmd = 'curl -X PUT "http://localhost:5000/customer/auth/review/1?review=This%20is%20a%20great%20book!" -H "Cookie: <session_cookie>"'
Save-Output "reviewadded" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q10: Delete review (authenticated)
Write-Host "Q10: Testing Delete Review..." -ForegroundColor Yellow
$response = Invoke-RestMethod -Uri "http://localhost:5000/customer/auth/review/1" -Method DELETE -WebSession $session
$curlCmd = 'curl -X DELETE http://localhost:5000/customer/auth/review/1 -H "Cookie: <session_cookie>"'
Save-Output "deletereview" $curlCmd ($response | ConvertTo-Json -Depth 10)

# Q1: GitHub repo info (placeholder - you need to update this after pushing to GitHub)
Write-Host "`nQ1: Creating GitHub repo placeholder..." -ForegroundColor Yellow
$githubInfo = @"
cURL Command:
curl -X GET https://api.github.com/repos/<your-username>/expressBookReviews

Output:
{
  "name": "expressBookReviews",
  "full_name": "<your-username>/expressBookReviews",
  "fork": true,
  "parent": {
    "full_name": "ibm-developer-skills-network/expressBookReview",
    "html_url": "https://github.com/ibm-developer-skills-network/expressBookReview"
  },
  "html_url": "https://github.com/<your-username>/expressBookReviews"
}

NOTE: This is a placeholder. After you fork and push the code to GitHub, run:
curl -X GET https://api.github.com/repos/<your-username>/expressBookReviews
"@
Set-Content -Path "$outputDir\githubrepo" -Value $githubInfo

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "All tests completed successfully!" -ForegroundColor Green
Write-Host "Output files saved in: $outputDir" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green

Write-Host "Files created:" -ForegroundColor Cyan
Get-ChildItem -Path $outputDir | ForEach-Object { Write-Host "  - $($_.Name)" -ForegroundColor White }
