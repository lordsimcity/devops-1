# Ce script sert à vérifier que les commandes nécessaires sont installées

function Test-Commande($Nom, $Arguments) {
    if (Get-Command $Nom -ErrorAction SilentlyContinue) {
        Write-Host "$Nom est disponible." -ForegroundColor Green
        & $Nom $Arguments
    } else {
        Write-Host "$Nom n'est pas accessible." -ForegroundColor Yellow
    }
    Write-Host ""
}

Write-Host "Dossier actuel :" -ForegroundColor Cyan
Get-Location
Write-Host ""

Test-Commande "git" "--version"
Test-Commande "docker" "--version"

if (Get-Command docker -ErrorAction SilentlyContinue) {
    Write-Host "Vérification de Docker Compose :" -ForegroundColor Cyan
    docker compose version
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Docker Compose ne répond pas. Vérifiez Docker Desktop." -ForegroundColor Yellow
    }
    Write-Host ""
    Write-Host "Test hello-world :" -ForegroundColor Cyan
    docker run --rm hello-world
} else {
    Write-Host "Docker Desktop doit être installé et démarré." -ForegroundColor Yellow
}
