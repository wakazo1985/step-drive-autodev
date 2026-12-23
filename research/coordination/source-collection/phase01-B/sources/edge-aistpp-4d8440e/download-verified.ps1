# Download only the exact publicly distributed EDGE package. No paid API or installs.
param([string]$Destination = (Join-Path $PSScriptRoot "downloaded"))
$ErrorActionPreference = "Stop"
$base = "https://huggingface.co/ZeyuLing/Motius-EDGE-AISTPP/resolve/4d8440edeb35c6330c7a3997183fb2033f4cddf7/"
$files = @(
    @{ Name="ATTRIBUTIONS.md"; Bytes=343; SHA256="fb93ead797f6ebbb6cadf7bcc09317b9cac7fc36760c040a09f48257f366295f" },
    @{ Name="LICENSE"; Bytes=1071; SHA256="6bc1614dbbe8f8254d7176a27f43f9633f678672bf4f4cd97f468354d02189d6" },
    @{ Name="README.md"; Bytes=8023; SHA256="944debce7982fef8ac0de5e5cc88c3d6fcb0ba1083d1e0e85532d5d2772fc010" },
    @{ Name="conversion_report.json"; Bytes=410; SHA256="49f826846e697dbe696d51bd56ae636c33dc6d36a1f426ed9118bc70e04d14de" },
    @{ Name="edge_config.json"; Bytes=1201; SHA256="682f228fd982fb6178de9bdfb936e0d4a45af5926f6488d653f350e78c253fc5" },
    @{ Name="model.safetensors"; Bytes=197896484; SHA256="c2da726c0e8132bfc68bbb70fc66cac3dc3eb9f7d5e7cb60997c5104027ad64f" },
    @{ Name="model_index.json"; Bytes=596; SHA256="f5b3bde7e3fb360f898eacbd95ae75f7e7b6bcfe798c50c41141b8267ade682d" },
    @{ Name="normalizer.npz"; Bytes=1710; SHA256="3add8540fdcfa7dcba1ec69705290b940bff613d1df0414bd58ab64e9f2b5d8d" }
)
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
foreach ($f in $files) {
    $path = Join-Path $Destination $f.Name
    if (Test-Path $path) {
        if ((Get-Item $path).Length -eq $f.Bytes -and (Get-FileHash $path -Algorithm SHA256).Hash.ToLowerInvariant() -eq $f.SHA256) { continue }
        throw "Existing file mismatch: $path; remove or move it before retrying."
    }
    $tmp = "$path.part"
    if (Test-Path $tmp) { throw "Partial download exists: $tmp" }
    Invoke-WebRequest -UseBasicParsing -Uri ($base + $f.Name) -OutFile $tmp
    if ((Get-Item $tmp).Length -ne $f.Bytes -or (Get-FileHash $tmp -Algorithm SHA256).Hash.ToLowerInvariant() -ne $f.SHA256) { throw "Integrity mismatch: $tmp" }
    Move-Item -LiteralPath $tmp -Destination $path
    Write-Output ("Verified: " + $f.Name)
}
