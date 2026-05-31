param(
    [ValidateSet("local", "docker")]
    [string]$Mode = "local"
)

$PROJECT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path

if ($Mode -eq "local") {
    Write-Host "Starting Streamlit app locally on port 5000..." -ForegroundColor Green
    Set-Location -LiteralPath $PROJECT_DIR
    streamlit run st.py --server.port 5000 --server.address 0.0.0.0
}

if ($Mode -eq "docker") {
    Write-Host "Building Docker image..." -ForegroundColor Green
    Set-Location -LiteralPath $PROJECT_DIR
    docker build -t sign-twoway .
    
    Write-Host "Running container on port 5000..." -ForegroundColor Green
    docker run -d --name sign-twoway -p 5000:5000 sign-twoway
    
    Write-Host "App running at http://localhost:5000" -ForegroundColor Cyan
}
