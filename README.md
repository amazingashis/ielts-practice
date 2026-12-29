# IELTS practice plan

An eight-day IELTS plan and practice site for two learners. It is a static page hosted with GitHub Pages.

- `index.html`: the site
- `keys.json`: answer keys for the reading, listening and drill exercises
- `feedback.json`: marks and feedback, keyed by submission id

- `helper/`: lets the site ask Claude through Claude Code on your own computer

## Marking on the page, through your own computer

Needs Python 3, and Claude Code installed and signed in. On Linux:

```bash
git clone https://github.com/amazingashis/ielts-practice
bash ielts-practice/helper/install.sh
```

On Windows, with Python and Claude Code installed, run this in PowerShell and keep the window open:

```powershell
irm https://amazingashis.github.io/ielts-practice/helper/helper.py -OutFile "$HOME\ielts-helper.py"
py "$HOME\ielts-helper.py"
```

Open the site in a browser on the same computer, type the code that the installer prints, and press Connect Claude.

- See the code again: `python3 helper/helper.py code`
- See what went wrong: `journalctl --user -u ielts-helper -n 20`
- Remove it: `bash helper/install.sh remove`

The helper listens on that computer only, accepts requests only from this site with the right code, and runs Claude with no tools. Each marking uses the plan of the account signed in to Claude Code. It is for that person's own use. Do not open port 8787 to a network or the internet, and never commit the code.

## Marking through GitHub issues

1. Finish an exercise and press Submit. Reading, listening and drills are scored on the page.
2. "Send to Claude on GitHub" opens a filled-in issue. Check it and create it.
3. Claude reads the open issues and adds feedback to `feedback.json`, which the site shows under Results.

Issues in this repository are public. Do not put personal details in answers.

Drafts, ticks, names and page marks are kept only in the browser that made them.
