#!/usr/bin/env bash
# Run one clean trial of the gm-session-review skill with `claude -p`.
#
# The run happens in a fresh temp folder that holds only a copy of the skill
# (as a project skill) and a copy of the transcript. `--setting-sources
# project,local` keeps the user's personal CLAUDE.md and settings out, and
# the new folder has no auto-memory. `--strict-mcp-config` keeps out MCP
# servers, such as the runner's claude.ai connectors.
#
# Usage: tools/trial-review.sh <transcript> <out-dir> "<request to the agent>" [extra files or folders...]
# Extra files or folders (for example a rules folder, GM notes, or earlier
# sessions' transcripts) are copied into the run folder next to the transcript.
# The request should read like a GM's own message, for example:
#   tools/trial-review.sh ~/transcripts/session-4.md \
#     /tmp/gm-review-trial/run-4 \
#     "Can you help me review the most recent session?" \
#     ~/transcripts/session-1.md ~/transcripts/session-2.md ~/transcripts/session-3.md
# Any Markdown file the agent creates in the run folder is copied to <out-dir>,
# whatever it names it.
set -euo pipefail

transcript=$1 out=$2 request=$3
shift 3
model=${MODEL:-opus} effort=${EFFORT:-high}
repo=$(cd "$(dirname "$0")/.." && pwd)

work=$(mktemp -d /tmp/gm-review-run.XXXXXX)
mkdir -p "$work/.claude/skills" "$out"
cp -r "$repo/skills/gm-session-review" "$work/.claude/skills/"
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
