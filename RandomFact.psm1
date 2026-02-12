#Lae Private Helperid
Get-ChildItem -Path $PSScriptRoot\Private\*.ps1 -Recurse -ErrorAction SilentlyContinue |
    ForEach-Object { . $_.FullName }

#Lae Public helperid
Get-ChildItem -Path $PSScriptRoot\Public\*.ps1 -Recurse -ErrorAction SilentlyContinue |
    ForEach-Object { . $_.FullName }

# Built-in andmed
$script:BuiltInFacts = @(
    [pscustomobject]@{Id = 1; Category = "Teadus"; Text = "Vaalade laul võib kesta minuteid kuni tunde"; Lang = "et"},
    [pscustomobject]@{Id = 2; Category = "Loodus"; Text = "Mägedes võib olla kuni 10% õhust hapnikku"; Lang = "et"},
    [pscustomobject]@{Id = 3; Category = "Ajalugu"; Text = "Vana-Egiptuses kasutati papüürust kirjutamiseks"; Lang = "et"},
    [pscustomobject]@{Id = 4; Category = "Tehnoloogia"; Text = "Esimene arvuti kaalutas üle 27 tonni"; Lang = "et"},
    [pscustomobject]@{Id = 5; Category = "Tervis"; Text = "Inimese süda lööb umbes 100 000 korda päevas"; Lang = "et"}
)