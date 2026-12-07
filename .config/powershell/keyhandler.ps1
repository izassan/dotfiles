Set-PSReadLineKeyHandler -Key Ctrl+g -ScriptBlock {
    if(-Not(Get-Command -ea SilentlyContinue fzf)){
        Write-Host "not found fzf command."
    }
    if(-Not(Get-Command -ea SilentlyContinue ghq)){
        Write-Host "not found ghq command."
    }
    $destinationPath = (ghq list -p | fzf)
    if(($null -eq $destinationPath) -Or ("" -eq $destinationPath)){
        return
    }
    [Microsoft.PowerShell.PSConsoleReadLine]::DeleteLine()
    [Microsoft.PowerShell.PSConsoleReadLine]::Insert("Set-Location $destinationPath")
    [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
    Clear-Host
}

Set-PSReadLineKeyHandler -Key Ctrl+z -ScriptBlock {
    [Microsoft.PowerShell.PSConsoleReadLine]::DeleteLine()
    [Microsoft.PowerShell.PSConsoleReadLine]::Insert("vim .")
    [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
}

# Fix for Backspace on Vim Terminal
Set-PSReadLineKeyHandler -Key Ctrl+Backspace -Function BackwardDeleteChar
Set-PSReadLineKeyHandler -Key Alt+Backspace -Function BackwardKillWord
Set-PSReadLineKeyHandler -Key Ctrl+Alt+Backspace -Function BackwardKillWord
