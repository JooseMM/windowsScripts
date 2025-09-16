# Globals
$GH_BASE = "https://github.com/JooseMM"
$CURRENT_PATH = Get-Location

# Function Definitions
function Get-Programs {
  winget install Microsoft.Powershell
  winget install Git --id  Git.Git
  winget install GlazeWM --id "glzr-io.glazewm"
  winget install Zebar --id "glzr-io.zebar"
  winget install Neovim --id Neovim.Neovim
  winget install starship --id Starship.Starship
}

function Set-Powershell {
  $documentDirectory = [Environment]::GetFolderPath('MyDocuments')
  $pwDirectory =  Join-Path $documentDirectory "WindowsPowerShell"
  $isPwDirectoryPresent = Test-Path $pwDirectory
  if($isPwDirectoryPresent -ne $true) 
  {
    New-Item -Path $documentDirectory -ItemType Directory -Name "WindowsPowerShell"
  }
}

function Get-Repositories {
  Set-Location $env:USERPROFILE\.config

  git clone "$GH_BASE/nvim.git"
  git clone "$GH_BASE/zebar.git"
  git clone "$GH_BASE/glazewm.git"
  git clone "$GH_BASE/starship.git"
}

function Set-ConfigurationDirectory {
  $ConfigDirectory = "$env:USERPROFILE\.config"
  $isConfigDirectoryPresent = Test-Path $ConfigDirectory
  if($isConfigDirectoryPresent -ne $true)
  {
    New-Item -Path $env:USERPROFILE -ItemType Directory -Name ".config"
  }

  Set-Location $ConfigDirectory
  git clone "$GH_BASE/powershell.git"
}

function Set-Example {
    param(
        [string]$CURRENT_PATH = (Get-Location).Path
    )

    Set-Location $CURRENT_PATH

    # Keybindings as a raw string
    $keybindings = @'
{
    "keybindings": [
	{ "id": "Terminal.CopyToClipboard", "keys": "ctrl+shift+c" },
	{ "id": "Terminal.PasteFromClipboard", "keys": "ctrl+shift+v" },
	{ "id": "Terminal.MoveFocusRight", "keys": "ctrl+l" },
	{ "id": "Terminal.ClosePane", "keys": "ctrl+x" },
	{ "id": "Terminal.SplitPaneDown", "keys": "ctrl+s" },
	{ "id": "Terminal.SplitPaneRight", "keys": "ctrl+v" },
	{ "id": "Terminal.MoveFocusDown", "keys": "ctrl+j" },
	{ "id": "Terminal.MoveFocusUp", "keys": "ctrl+k" },
	{ "id": "Terminal.MoveFocusLeft", "keys": "ctrl+h" },
	{ "id": "Terminal.ResizePaneRight", "keys": "ctrl+shift+l" },
	{ "id": "Terminal.ResizePaneLeft", "keys": "ctrl+shift+h" },
	{ "id": "Terminal.ResizePaneDown", "keys": "ctrl+shift+j" },
	{ "id": "Terminal.ResizePaneUp", "keys": "ctrl+shift+k" },
	{ "id": "Terminal.DuplicateTab", "keys": "ctrl+t" }
    ]
}
'@

    # Schemes as a raw string
    $schemes = @'
{
    "schemes": [
	{
	    "name": "Gruvbox Dark",
	    "background": "#282828",
	    "black": "#282828",
	    "blue": "#458588",
	    "brightBlack": "#928374",
	    "brightBlue": "#83A598",
	    "brightCyan": "#8EC07C",
	    "brightGreen": "#B8BB26",
	    "brightPurple": "#D3869B",
	    "brightRed": "#FB4934",
	    "brightWhite": "#EBDBB2",
	    "brightYellow": "#FABD2F",
	    "cursorColor": "#FFFFFF",
	    "cyan": "#689D6A",
	    "foreground": "#EBDBB2",
	    "green": "#98971A",
	    "purple": "#B16286",
	    "red": "#CC241D",
	    "selectionBackground": "#FFFFFF",
	    "white": "#A89984",
	    "yellow": "#D79921"
	}
    ]
}
'@

    # Write to files
    Set-Content -Path "$CURRENT_PATH\keybindings-example.json" -Value $keybindings
    Set-Content -Path "$CURRENT_PATH\schemes-example.json" -Value $schemes

    Write-Output "Take what you need from 'keybindings-example' and 'schemes-example' files and paste it into your powershell settings file"
    Write-Output "Usually is located at %LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_<GUID>\LocalState\settings.json"
}

# Install needed programs
Get-Programs
# Set powershell profile
Set-Powershell
# Create configuration folder if needed
Set-ConfigurationDirectory
# Clone needed repositories
Get-Repositories
# Create examples for Windows Terminal settings file
Set-Example

