# ml-ppt

A skill for Claude Code and Google Antigravity that makes editable PowerPoint decks on machine learning and deep learning topics, using [PPT Master](https://github.com/hugohe3/ppt-master).

## Set up on a new Windows device

Install Git, Python 3.10+, PowerPoint, and Claude Code or Antigravity. This repo is private, so sign in to GitHub with an account that can access it. Then run **one** of these in PowerShell.

### Claude Code only

```powershell
git clone https://github.com/Vedant-Khot/ml-ppt.git "$HOME\.claude\skills\ml-ppt"
powershell -ExecutionPolicy Bypass -File "$HOME\.claude\skills\ml-ppt\setup.ps1"
```

### Antigravity only

```powershell
git clone https://github.com/Vedant-Khot/ml-ppt.git "$HOME\.gemini\config\skills\ml-ppt"
powershell -ExecutionPolicy Bypass -File "$HOME\.gemini\config\skills\ml-ppt\setup.ps1"
```

### Both

One copy, linked into Antigravity. Do not delete the `.claude` copy, because both apps use it.

```powershell
git clone https://github.com/Vedant-Khot/ml-ppt.git "$HOME\.claude\skills\ml-ppt"
powershell -ExecutionPolicy Bypass -File "$HOME\.claude\skills\ml-ppt\setup.ps1"
New-Item -ItemType Directory -Force "$HOME\.gemini\config\skills" | Out-Null
New-Item -ItemType Junction -Path "$HOME\.gemini\config\skills\ml-ppt" -Target "$HOME\.claude\skills\ml-ppt"
```

`setup.ps1` downloads PPT Master to `ppt-master` in your home folder (or uses `D:\projects\PPT` if it is already there) and installs the Python packages.

## Use

Restart the app and start a new conversation.

Claude Code:

```
/ml-ppt Backpropagation, college seminar, undergraduate, 15 slides
```

Antigravity:

```
Use the ml-ppt skill to make a deck on Backpropagation, college seminar, undergraduate, 15 slides
```

You can also give paths to reference documents. Finished decks are saved under `projects\<deck>\exports` in the PPT Master folder. They are not part of this repo.

## Update

```powershell
git -C "$HOME\.claude\skills\ml-ppt" pull
```

For the Antigravity-only setup, use `$HOME\.gemini\config\skills\ml-ppt` instead.
