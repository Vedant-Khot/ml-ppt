# Download PPT Master (if missing) and install the Python packages. Safe to run again.
param([string]$Dir = $(if (Test-Path 'D:\projects\PPT\skills\ppt-master') { 'D:\projects\PPT' } else { "$HOME\ppt-master" }))
$ErrorActionPreference = 'Stop'
if (-not (Test-Path "$Dir\skills\ppt-master")) {
    git clone --depth 1 https://github.com/hugohe3/ppt-master.git $Dir
    if ($LASTEXITCODE) { throw 'git clone failed' }
}
python -m pip install -r "$Dir\requirements.txt" matplotlib scikit-learn torch
if ($LASTEXITCODE) { throw 'pip install failed' }
python "$Dir\skills\ppt-master\scripts\attribution_guard.py"
if ($LASTEXITCODE) { throw 'PPT Master integrity check failed' }
"Ready. PPT Master is in $Dir. Restart Claude Code or Antigravity to use ml-ppt"
