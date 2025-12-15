# Set Java and Maven paths
$env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot"
$env:Path = "C:\Program Files\Apache\maven\bin;$env:JAVA_HOME\bin;$env:Path"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Smart Travel Booking Platform" -ForegroundColor Cyan
Write-Host "Starting All Services..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Start User Service
Write-Host "Starting User Service on port 8081..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\user-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"
Start-Sleep -Seconds 15

# Start Flight Service
Write-Host "Starting Flight Service on port 8082..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\flight-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"
Start-Sleep -Seconds 15

# Start Hotel Service
Write-Host "Starting Hotel Service on port 8083..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\hotel-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"
Start-Sleep -Seconds 15

# Start Notification Service
Write-Host "Starting Notification Service on port 8086..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\notification-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"
Start-Sleep -Seconds 15

# Start Payment Service
Write-Host "Starting Payment Service on port 8085..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\payment-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"
Start-Sleep -Seconds 15

# Start Booking Service
Write-Host "Starting Booking Service on port 8084..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\booking-service'; `$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot'; `$env:Path='C:\Program Files\Apache\maven\bin;'+`$env:JAVA_HOME+'\bin;'+`$env:Path; mvn spring-boot:run"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "All services are starting!" -ForegroundColor Green
Write-Host "Wait for all services to fully start" -ForegroundColor Green
Write-Host "Then test: http://localhost:8084/api/bookings" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
