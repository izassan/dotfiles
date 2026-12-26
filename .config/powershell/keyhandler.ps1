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


Set-PSReadLineKeyHandler -Key Ctrl+s -ScriptBlock {
    $hosts = Get-Content "$HOME\.ssh\config" |
        Where-Object { $_ -match '^\s*Host\s+' } |
        ForEach-Object {
            ($_ -replace '^\s*Host\s+', '').Split(' ')
        } |
        Where-Object { $_ -notmatch '[*?!]' } |
        Sort-Object -Unique

    $selected = $hosts | fzf

    if ($selected) {
        [Microsoft.PowerShell.PSConsoleReadLine]::DeleteLine()
        [Microsoft.PowerShell.PSConsoleReadLine]::Insert("ssh $selected")
        [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
    }
}

# Fix for Backspace on Vim Terminal
Set-PSReadLineKeyHandler -Key Ctrl+Backspace -Function BackwardDeleteChar
Set-PSReadLineKeyHandler -Key Alt+Backspace -Function BackwardKillWord
Set-PSReadLineKeyHandler -Key Ctrl+Alt+Backspace -Function BackwardKillWord
