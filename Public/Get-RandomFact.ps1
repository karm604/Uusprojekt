function Get-RandomFact {
    <#
    .SYNOPSIS
    Tagastab juhusliku fakti.

    .DESCRIPTION
Get-RandomFact tagastab juhuslikke fakte kas mooduli sisemistest andmetest (BuiltIn),
välistest failidest (JSON/CSV) või URL-ist (JSON)

.PARAMETER category
Filtreerib fakte kategooria järgi (Teadus, Loodus, Ajalugu, Tehnoloogia, Tervis).

.PARAMETER Count
Mitu fakti tagastada. Vaikimisi 1.

.PARAMETER Source
Valib faktide allika: BuiltIn, JSON, CSV, URL. Vaikimisi BuiltIn.

.PARAMETER Path
Faili tee, kui Source on JSON või CSV. .PARAMETER Url URL, kui Source on URL. .EXAMPLE Get-RandomFact -Category Teadus -Count 3 Tagastab 3 juhuslikku teadusfakti. .EXAMPLE Get-RandomFact -Source JSON -Path "C:\faktid.json" -Count 5 Tagastab 5 juhuslikku fakti JSON-failist. .EXAMPLE Get-RandomFact -Source URL -Url "https://example.com/faktid.json" -Count 2 Tagastab 2 juhuslikku fakti URL-ist. .NOTES Autor: [Teie Nimi] Loomise kuupäev: [Loomise Kuupäev]

.PARAMETER Uri
Kui Source on URL, siis määrab faktide allika URL-i.

.EXAMPLE
Get-RandomFact 

.EXAMPLE
Get-RandomFact -count 3

.EXAMPLE
Get-RandomFact -Category teadus -Count 2

.EXAMPLE
Get-RandomFact -Source File -Path .\Data\randomfacts.json -Count 3
#>

[CmdletBinding()]
param (
    [string]$Category,

    [ValidateRange(1, 100)]
    [int]$Count = 1,
    [ValidateSet("BuiltIn", "JSON", "CSV", "URL")]
    [string]$Source = "BuiltIn",
    [string]$Path,
    [string]$Url
)
$data = Get-FactData -Source $Source -Path $Path -Url $Url

if ($Category) {
    $data = $data | Where-Object { $_.Category -eq $Category}
}

if (-not $data -or $data.Count -eq 0) {
    Write-Error "Ei leitud ühtegi fakti kategooria järgi: $Category"
    return
}

$max = [Math]::Min($Count, $data.Count)
$data | Get-Random -Count $max | Format-Table -AutoSize


}