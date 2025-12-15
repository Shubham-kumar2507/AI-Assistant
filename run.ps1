# ========================================
# Web-Based Chatbot - Project Runner
# ========================================
# This script builds and runs the chatbot application

Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║       Web-Based Chatbot - Spring Boot Application             ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Get the project directory
$projectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectDir

Write-Host "📁 Project Directory: $projectDir" -ForegroundColor Green
Write-Host ""

# Step 1: Clean and Build
Write-Host "🔨 Building project with Maven..." -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor DarkGray
mvn clean compile package -DskipTests -q
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build failed! Please check your Maven installation." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Build completed successfully!" -ForegroundColor Green
Write-Host ""

# Step 2: Run the application
Write-Host "🚀 Starting application on http://localhost:8080" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor DarkGray
Write-Host "📝 Application started! Open your browser and navigate to:" -ForegroundColor Cyan
Write-Host "   http://localhost:8080" -ForegroundColor Blue
Write-Host ""
Write-Host "🧪 Test the chatbot with these hardcoded responses:" -ForegroundColor Magenta
Write-Host "   • 'Hello' or 'Hi' - Greeting responses" -ForegroundColor DarkMagenta
Write-Host "   • 'How are you?' - How are you responses" -ForegroundColor DarkMagenta
Write-Host "   • 'What is DevOps?' - DevOps explanation" -ForegroundColor DarkMagenta
Write-Host "   • 'What is Maven?' - Maven explanation" -ForegroundColor DarkMagenta
Write-Host "   • 'What is Spring Boot?' - Spring Boot explanation" -ForegroundColor DarkMagenta
Write-Host "   • 'Help' - Show available commands" -ForegroundColor DarkMagenta
Write-Host ""
Write-Host "⏹️  Press Ctrl+C to stop the application" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor DarkGray
Write-Host ""

# Run the JAR file
java -jar "$projectDir\target\chatbot-1.0.0.jar"
