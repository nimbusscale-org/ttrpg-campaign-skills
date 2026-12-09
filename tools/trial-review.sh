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
# Extra files or folders (for example a rules folder, GM notes, or a player's
# character notes) are copied into the run folder next to the transcript.
# The request should read like the GM's or player's own message and name the
# transcript by its file name, for example:
#   tools/trial-review.sh ~/transcripts/session-4.md \
#     /tmp/gm-review-trial/run-4 \
#     "I GM a Mythic Bastionland campaign. Here's session 4 (session-4.md). Can you review how I ran it? Save the review as review.md."
#   SKILL=player-session-review tools/trial-review.sh ~/transcripts/session-4.md \
#     /tmp/player-review-trial/run-4 \
#     "I play Ilsa in a Mythic Bastionland campaign. Here's session 4 (session-4.md). How did I play? Save the review as review.md."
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
claude -p "$request" \
  --model "$model" --effort "$effort" \
  --setting-sources project,local --strict-mcp-config \
  --allowedTools "Read Write Edit Glob Grep Bash Skill" \
  --output-format json > "$out/result.json"

session=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["session_id"])' "$out/result.json")

# Ask for run notes in a follow-up turn, so the review itself is untouched.
claude -p "Separately from the review: in a few short bullets, say how you read the transcript (how many pieces, and whether you confirmed you reached the last line), which principles file you used, the review's approximate word count, and anywhere the skill's instructions were unclear or hard to follow." \
  --resume "$session" --model "$model" --effort "$effort" \
  --setting-sources project,local --strict-mcp-config \
  --allowedTools "Read Glob Grep Bash" > "$out/run-notes.md"

cp "$work/review.md" "$out/" 2>/dev/null || true
echo "Done: $out"
