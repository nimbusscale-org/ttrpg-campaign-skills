#!/usr/bin/env bash
# Run one clean trial of a review skill with `claude -p`.
# Set SKILL to pick which skill to test (default: gm-session-review), for
# example SKILL=player-session-review.
#
# The run happens in a fresh temp folder that holds only a copy of the skill
# (as a project skill) and a copy of the transcript. `--setting-sources
# project,local` keeps the user's personal CLAUDE.md and settings out, and
# the new folder has no auto-memory. `--strict-mcp-config` keeps out MCP
# servers, such as the runner's claude.ai connectors.
#
# Usage: tools/trial-review.sh <transcript> <out-dir> "<request to the agent>" [extra files or folders...]
# Extra files or folders (for example a rules folder, GM notes, a player's
# character notes, or earlier sessions' transcripts and reviews) are copied
# into the run folder next to the transcript.
# The request should read like the GM's or player's own message, for example:
#   tools/trial-review.sh ~/transcripts/session-4.md \
#     /tmp/gm-review-trial/run-4 \
#     "Can you help me review the most recent session?" \
#     ~/transcripts/session-1.md ~/transcripts/session-2.md ~/transcripts/session-3.md
#   SKILL=player-session-review tools/trial-review.sh ~/transcripts/session-4.md \
#     /tmp/player-review-trial/run-4 \
#     "I play Ilsa. Can you review the most recent session and tell me how I played?" \
#     ~/transcripts/session-3.md ~/reviews/session-3-review.md
# Any Markdown file the agent creates in the run folder is copied to <out-dir>,
# whatever it names it.
set -euo pipefail

transcript=$1 out=$2 request=$3
shift 3
skill=${SKILL:-gm-session-review} model=${MODEL:-opus} effort=${EFFORT:-high}
repo=$(cd "$(dirname "$0")/.." && pwd)

[ -d "$repo/skills/$skill" ] || { echo "No such skill: $skill" >&2; exit 1; }

work=$(mktemp -d "/tmp/$skill-run.XXXXXX")
mkdir -p "$work/.claude/skills" "$out"
cp -r "$repo/skills/$skill" "$work/.claude/skills/"
cp "$transcript" "$work/"
for extra in "$@"; do cp -r "$extra" "$work/"; done

cd "$work"
touch "$work/.run-start"
claude -p "$request" \
  --model "$model" --effort "$effort" \
  --setting-sources project,local --strict-mcp-config \
  --allowedTools "Read Write Edit Glob Grep Bash Skill" \
  --output-format json > "$out/result.json"

session=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["session_id"])' "$out/result.json")

# Ask for run notes in a follow-up turn, so the review itself is untouched.
claude -p "Separately from the review: in a few short bullets, say how you read the transcript (how many pieces, and whether you confirmed you reached the last line), which principles file you used, the review's approximate word count, anywhere the skill's instructions were unclear or hard to follow, and for each top item, which principle and **Look for** line it matched, whether anything besides the principle put it in the top items, and which items you swapped out and why." \
  --resume "$session" --model "$model" --effort "$effort" \
  --setting-sources project,local --strict-mcp-config \
  --allowedTools "Read Glob Grep Bash" > "$out/run-notes.md"

find "$work" -path "$work/.claude" -prune -o -type f -name '*.md' \
  -newer "$work/.run-start" -exec cp {} "$out/" \;
echo "Done: $out"
