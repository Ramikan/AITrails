# Define the URL of the certificate file
$certUrl = "https://raw.githubusercontent.com/Ramikan/AITrails/refs/heads/main/thruster_ca.crt"
# Define the local path to save the downloaded certificate
$localCertPath = "$env:TEMP\thruster_ca.crt"

# Define the proxy IP or hostname and port
$proxyIPOrHostname = "192.168.1.106"
$proxyPort = 8080

# Download the certificate from the specified URL
Invoke-WebRequest -Uri $certUrl -OutFile $localCertPath

# Check if the certificate file was downloaded successfully
if (-Not (Test-Path $localCertPath)) {
    Write-Host "Failed to download certificate from: $certUrl"
    exit 1
}

# Import the certificate into the Trusted Root Certification Authorities store
Import-PfxCertificate -FilePath $localCertPath -CertStoreLocation Cert:\LocalMachine\Root -Password $null

# Check if the import was successful
if ($LASTEXITCODE -eq 0) {
    Write-Host "Certificate imported successfully into Trusted Root Certification Authorities store."
} else {
    Write-Host "Failed to import certificate. Error code: $LASTEXITCODE"
    exit 1
}

# Set up proxy settings
$proxySettingsPath = "HKLM:\Software\Microsoft\Windows\CurrentVersion\Internet Settings"

# Enable proxy
Set-ItemProperty -Path $proxySettingsPath -Name ProxyEnable -Value 1

# Set proxy server address and port
Set-ItemProperty -Path $proxySettingsPath -Name ProxyServer -Value "$proxyIPOrHostname:$proxyPort"

Write-Host "Proxy settings configured successfully."

Write-Host "Script execution completed."
