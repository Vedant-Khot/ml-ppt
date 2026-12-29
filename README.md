# ml-ppt

A Claude Code command that makes editable PowerPoint decks on machine learning and deep learning topics, using [PPT Master](https://github.com/hugohe3/ppt-master).

## Set up on a new Windows device

Needs Claude Code, Git, Python 3.10+ and PowerPoint. In PowerShell:

```powershell
git clone https://github.com/Vedant-Khot/ml-ppt.git "$HOME\.claude\skills\ml-ppt"
powershell -ExecutionPolicy Bypass -File "$HOME\.claude\skills\ml-ppt\setup.ps1"
```

Restart Claude Code, then:

```
/ml-ppt Backpropagation, college seminar, undergraduate, 15 slides
```

Finished decks are saved under `projects\<deck>\exports` in the PPT Master folder. They are not part of this repo.
