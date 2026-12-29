# IELTS practice plan

An eight-day IELTS plan and practice site for two learners. It is a static page hosted with GitHub Pages.

- `index.html`: the site
- `keys.json`: answer keys for the reading, listening and drill exercises
- `feedback.json`: marks and feedback, keyed by submission id

## How marking works

1. A learner finishes an exercise and presses Submit. Reading, listening and drills are scored on the page.
2. "Send to Claude on GitHub" opens a filled-in issue. The learner checks it and presses the button to create it.
3. Claude reads the open issues, adds feedback to `feedback.json`, and the site shows it under Results.

Issues in this repository are public. Do not put personal details in answers.

Drafts, ticks and names are kept only in the browser that made them.
