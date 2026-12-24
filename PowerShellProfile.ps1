Set-PSReadLineKeyHandler -Key Tab -BriefDescription AcceptSuggestionOrComplete -ScriptBlock {
    param($key, $arg)

    [string]$line = ''
    [int]$cursor = 0
    [Microsoft.PowerShell.PSConsoleReadLine]::GetBufferState([ref]$line, [ref]$cursor)

    if ($cursor -eq $line.Length) {
        [Microsoft.PowerShell.PSConsoleReadLine]::AcceptSuggestion($key, $arg)
        [string]$updatedLine = ''
        [Microsoft.PowerShell.PSConsoleReadLine]::GetBufferState([ref]$updatedLine, [ref]$cursor)
        if ($updatedLine -cne $line) {
            return
        }
    }

    [Microsoft.PowerShell.PSConsoleReadLine]::Complete($key, $arg)
}
