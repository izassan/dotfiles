function prompt {
    $majarVer = $PSVersionTable.PSVersion.Major.ToString()
    $minorVer = $PSVersionTable.PSVersion.Minor.ToString()
    $version = $majarVer + "." + $minorVer
    $prompt = "PS$version" + `
        $executionContext.SessionState.Path.CurrentLocation + `
        "$('>' * ($nestedPromptLevel + 1))"
    Write-Output $prompt
}
