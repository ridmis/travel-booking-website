# Test script for Smart Travel Booking Platform

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing Smart Travel Booking Platform" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Wait for services to start
Write-Host "Waiting for services to start (60 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 60

Write-Host ""
Write-Host "Testing individual services..." -ForegroundColor Yellow
Write-Host ""

# Test User Service
Write-Host "1. Testing User Service (8081)..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/users/1" -Method Get
    Write-Host "   ✓ User Service is running!" -ForegroundColor Green
    Write-Host "   User: $($response.name) - $($response.email)" -ForegroundColor Gray
} catch {
    Write-Host "   ✗ User Service is not responding" -ForegroundColor Red
}

Write-Host ""

# Test Flight Service
Write-Host "2. Testing Flight Service (8082)..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8082/api/flights/200" -Method Get
    Write-Host "   ✓ Flight Service is running!" -ForegroundColor Green
    Write-Host "   Flight: $($response.flightNumber) - $($response.origin) to $($response.destination)" -ForegroundColor Gray
} catch {
    Write-Host "   ✗ Flight Service is not responding" -ForegroundColor Red
}

Write-Host ""

# Test Hotel Service
Write-Host "3. Testing Hotel Service (8083)..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8083/api/hotels/55" -Method Get
    Write-Host "   ✓ Hotel Service is running!" -ForegroundColor Green
    Write-Host "   Hotel: $($response.name) - $($response.location)" -ForegroundColor Gray
} catch {
    Write-Host "   ✗ Hotel Service is not responding" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing Complete Booking Flow..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test Booking Service (Full Flow)
Write-Host "Creating a booking..." -ForegroundColor Yellow
Write-Host ""

$bookingRequest = @{
    userId = 1
    flightId = 200
    hotelId = 55
    travelDate = "2025-01-10"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8084/api/bookings" `
        -Method Post `
        -ContentType "application/json" `
        -Body $bookingRequest
    
    Write-Host "✓ BOOKING SUCCESSFUL!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Booking Details:" -ForegroundColor Cyan
    Write-Host "  Booking ID: $($response.bookingId)" -ForegroundColor White
    Write-Host "  User ID: $($response.userId)" -ForegroundColor White
    Write-Host "  Flight ID: $($response.flightId)" -ForegroundColor White
    Write-Host "  Hotel ID: $($response.hotelId)" -ForegroundColor White
    Write-Host "  Travel Date: $($response.travelDate)" -ForegroundColor White
    Write-Host "  Total Cost: `$$($response.totalCost)" -ForegroundColor White
    Write-Host "  Status: $($response.status)" -ForegroundColor White
    Write-Host "  Message: $($response.message)" -ForegroundColor White
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "ALL TESTS PASSED! ✓" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    
} catch {
    Write-Host "✗ BOOKING FAILED!" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Make sure all services are running:" -ForegroundColor Yellow
    Write-Host "  - User Service (8081)" -ForegroundColor Yellow
    Write-Host "  - Flight Service (8082)" -ForegroundColor Yellow
    Write-Host "  - Hotel Service (8083)" -ForegroundColor Yellow
    Write-Host "  - Booking Service (8084)" -ForegroundColor Yellow
    Write-Host "  - Payment Service (8085)" -ForegroundColor Yellow
    Write-Host "  - Notification Service (8086)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
