# ttrpg-campaign-skills

Agent skills for people who run and play tabletop role-playing games. Each skill is a folder with a `SKILL.md` file, in the open Agent Skills format, so it works in Claude Code, Codex, Claude.ai and ChatGPT.

## Skills

| Skill | What it does |
|---|---|
| [gm-session-review](skills/gm-session-review/SKILL.md) | Reviews a recorded session from the GM's side and coaches the GM on what to try next time. Works with any game system. Give it a session transcript (for example a Discord voice recording) and ask something like "Can you review how I ran this session?" If the game's rules or your prep notes are in the same folder or project, it uses them to sharpen its suggestions. |
| [player-session-review](skills/player-session-review/SKILL.md) | Reviews a recorded session from one player's side: where your character is growing, and what you could try next time. It's meant for players reviewing their own play, not for GMs reviewing their players. Works with any game system. Give it a session transcript, tell it which speaker or character is you, and ask something like "How did I play this session?" If notes on your character, such as a backstory or what you intend for them, are in the same folder or project, it compares them with how the character came across. If earlier transcripts or your earlier reviews are there too, it searches the transcripts to check facts and follows up on what the last review suggested. |

## Install

First get a copy of the skill folders: clone this repository, or download it as a ZIP from GitHub and unzip it. Each skill lives in `skills/<skill-name>/`. Copy the whole folder, not just `SKILL.md`, because the skill reads files in its `references/` folder. The steps below install both skills where that's a simple copy, and use `gm-session-review` otherwise. For the player skill, use `player-session-review` in its place.

Menu names in the apps change often. If a step below doesn't match what you see, look for "Skills" in the app's sidebar or settings.

### Claude Code

Copy the skill folder into your personal skills folder, so it's available in every project:

```sh
mkdir -p ~/.claude/skills
cp -r skills/gm-session-review ~/.claude/skills/
cp -r skills/player-session-review ~/.claude/skills/
```

To use it in one project only, copy it into that project's `.claude/skills/` folder instead. Claude uses the skill when you ask for a session review. You can also start it directly with `/gm-session-review` or `/player-session-review`.

### Codex

Copy the skill folder into your personal skills folder:

```sh
mkdir -p ~/.agents/skills
cp -r skills/gm-session-review ~/.agents/skills/
cp -r skills/player-session-review ~/.agents/skills/
```

To use it in one repository only, copy it into that repository's `.agents/skills/` folder instead. If the skill doesn't show up, restart Codex.

### Claude.ai

1. Turn on code execution, which skills need. On Free, Pro and Max plans, go to **Settings > Capabilities** and turn on **Code execution and file creation**. On Team and Enterprise plans, an admin turns it on.
2. Make a ZIP with the skill folder at its top level:

   ```sh
   cd skills
   zip -r gm-session-review.zip gm-session-review
   ```

   Zip the folder itself, not the files inside it. Claude.ai doesn't recognize a ZIP with `SKILL.md` at the top.
3. Go to **Plugins** in the sidebar (or claude.ai/plugins), select **Add**, then **Upload skill**. If you don't see **Upload skill**, select **Upload plugin**. Upload the ZIP.

On older layouts, the upload is under **Customize > Skills**: select **+**, then **Create skill**, then **Upload a skill**.

### ChatGPT

Skills are available on ChatGPT Business, Enterprise, Healthcare and Edu plans. A workspace admin may need to allow skill uploads.

1. In the sidebar, select **Plugins**, then the **Skills** tab.
2. Select **Add**, then **Upload from your computer**.
3. Upload the `gm-session-review` folder. If it asks for a single file, upload the ZIP from the Claude.ai steps above.

ChatGPT scans an uploaded skill before it becomes available.

## For contributors

- `docs/gm-session-review-notes.md` and `docs/player-session-review-notes.md` have design notes and lessons from testing each skill.
- `tools/trial-review.sh` runs one clean test of a review skill with `claude -p`, away from your personal settings and memory. Set `SKILL=player-session-review` to test the player skill.
