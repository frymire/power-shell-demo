# power-shell-demo
Some custom PowerShell scripts that I tend to reuse.

### Notes to Self ###
Add this directory to the user or system path.

Set the Powershell Execution Policy to allow local scripts:

<code>Set-ExecutionPolicy -ExecutionPolicy RemoteSigned</code>

To set up a profile file, run the following script:

<code>if (!(Test-Path -Path $PROFILE)) {
  New-Item -ItemType File -Path $PROFILE -Force
}</code>

This will create a ps1 profile file at $PROFILE\Microsoft.PowerShell_profile.ps1 which you can
edit with custom commands to set up your environment.

To use custom scripts at the command line, set up aliases in this profile file, using a command like:

<code>Set-Alias myScript "C:\Path\To\Script\CustomScript.ps1".</code>

To upgrade PowerShell...
> winget search Microsoft.PowerShell
> winget install --id Microsoft.Powershell --source winget

### Fix Tab completion in PowerShell 7

This profile makes Tab accept the gray inline suggestion, so you can fill in
the suggested command with Tab instead of Right Arrow. When there is no inline
suggestion, Tab completes command names and paths Bash-style. It fills in the
shared prefix and lets you press Tab again to see the matches.

#### Restore the profile after cloning

After cloning this repo, run the following in PowerShell 7 to open your
all-hosts profile. Create the file if it does not exist.

```powershell
New-Item -ItemType Directory -Path (Split-Path -Parent $PROFILE.CurrentUserAllHosts) -Force | Out-Null
notepad $PROFILE.CurrentUserAllHosts
```

Add this block to the file and replace the path if you cloned the repo elsewhere.
Open a new PowerShell session to load it.

```powershell
if (Test-Path -LiteralPath 'C:\code\power-shell-demo\PowerShellProfile.ps1' -PathType Leaf) {
    . 'C:\code\power-shell-demo\PowerShellProfile.ps1'
}
```
