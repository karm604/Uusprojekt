function Get-FactData {
    param(
        [ValidateSet("BuiltIn", "JSON", "CSV", "URL")]
        [string]$Source,
        [string]$Path,
        [string]$Url
    )

    switch ($Source) {
        "BuiltIn" {
            return Get-BuiltInFacts
        }
        "JSON" {
            if (-not $Path) {
                Write-Error "Faili tee on kohustuslik, kui allikaks on JSON."
                return
            }
            return Get-FactsFromJson -Path $Path
        }
        "CSV" {
            if (-not $Path) {
                Write-Error "Faili tee on kohustuslik, kui allikaks on CSV."
                return
            }
            return Get-FactsFromCsv -Path $Path
        }
        "URL" {
            if (-not $Url) {
                Write-Error "URL on kohustuslik, kui allikaks on URL."
                return
            }
            return Get-FactsFromUrl -Url $Url
        }
    }   
}