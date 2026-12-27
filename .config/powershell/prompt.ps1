function prompt {
    $majarVer = $PSVersionTable.PSVersion.Major.ToString()
    $minorVer = $PSVersionTable.PSVersion.Minor.ToString()
    $psVersion = "PS$($majarVer + "." + "$minorVer")"
    $first = "$PSVersion $($executionContext.SessionState.Path.CurrentLocation)"
    Write-Host $first -ForegroundColor green

    $next = "$('>' * ($nestedPromptLevel + 1)) "
    Write-Output "$next"
}
