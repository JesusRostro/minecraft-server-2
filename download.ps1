$url = "https://piston-data.mojang.com/v1/objects/f69c284232d7c7580bd89a5a4931c3581eae1378/server.jar"
$output = "$PSScriptRoot\server.jar"

Write-Host "Descargando servidor de Minecraft 1.19.2..."
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $webClient = New-Object System.Net.WebClient
    $webClient.DownloadFile($url, $output)
    Write-Host "Descarga completada exitosamente!"
} catch {
    Write-Host "Error durante la descarga: $_"
}