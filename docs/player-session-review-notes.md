# player-session-review: design notes

Notes for people working on the skill. The agent running the skill doesn't read this file.

## What the skill is for

A player runs it on their own play. It isn't meant for a GM reviewing their players. The skill doesn't try to block that. Instead, it writes every review as if the player will read it: it speaks to the player as "you", stays in a coaching tone, and never ranks the player against others. That way, a review run by someone else still holds nothing that would shame the player.

The review covers one player. The GM and the other players appear only where they touch that player's play. It doesn't review the GM's running or the other players' play. The gm-session-review skill covers the GM.

## Decisions so far

- **Five principles.** Want something, Show it through choices, Roll with the punches, Play as a team, and Leave your mark. They draw on Chasing Adventure's player principles, PbtA games and improv. Leave your mark mirrors the GM skill's Let Players Leave Their Mark, so the two skills read as a pair.
- **No "take exciting risks" principle.** Chasing Adventure can ask for boldness because its characters only die when the player allows it. In a lethal game, caution is often the smart play, and the principle would coach a cautious character to be someone else. The useful part, not shielding the character from every complication, is folded into Roll with the punches.
- **Coach how the character is played, not who they are.** The review never asks a character to be braver, kinder or more talkative. The exception: the player is responsible for a character with a reason to be in the story and to work with the group. "That's what my character would do" doesn't excuse a character who pulls against the group.
- **How much a player may invent depends on the table.** The universal principles only coach inventing world facts when the session shows the table allows it. A game's own principles file can widen this, for example for a PbtA game where players are expected to invent freely.
- **No speaking-time numbers.** Spotlight is judged by which moments mattered, the same way the GM skill does it. The review does point out when the player took over other players' moments. It never coaches a quiet player to talk more for its own sake.
- **The player's intentions come last.** The review reads the player's notes on their character after the transcript. That way it finds how the character came across before comparing that with what the player meant.
- **Growth, not a portrait.** The character section is "Where <character> is growing": what tested the character, what changed or held, and openings to grow into. A full picture of the character's traits only helps in the first session or two. By session 20 the player already knows who their character is.
- **Earlier transcripts are searched, never read in full.** Only this session's transcript is read in full. Earlier ones are searched for specific things, such as whether the character did something before or where a thread started. This keeps the cost flat as a campaign grows, and stops the review from calling something new when it isn't.
- **Step 6 tells the agent to go looking.** A Codex run in a campaign repo didn't use any of the notes there. Step 6 now says to check for notes and earlier transcripts, and to search them for the people, places and storylines in each part of the review. That includes the strengths and the growth section, since earlier context can explain why a scene worked or mattered. It also says not to use the GM's private notes, since a shared campaign folder may hold them.
- **Earlier reviews come after the fresh look.** The review picks its top items from this session first, then reads the most recent earlier review in full. Earlier reviews let it follow up on last time's "Next time" lines, name patterns across sessions, and avoid repeating the same advice. Like notes, they can deepen an item but can't add one.
- **The review starts a conversation.** The player is expected to talk the review through with the agent afterward. So the skill doesn't try to judge when to bring up character creation ideas, or when to stop. The agent uses its judgment in the review, and the player steers in the conversation that follows. When the player pushes back on a finding, the agent offers to add a "Your response" note to the saved review, so the next review doesn't coach the same thing again.

## Adding principles for a game

1. Create `skills/player-session-review/references/<game>.md`, for example `chasing-adventure.md`.
2. Give each principle the same shape as `universal.md`: a short description, a **Look for** list (good play and opportunities), **Coaching moves**, and a *Next time* line. The review steps in `SKILL.md` rely on that shape.
3. Say how much players at this game's tables usually add to the world, so Leave your mark is tuned for it.
4. Add a row for the file to the table in step 2 of `SKILL.md`.

A game's file replaces `universal.md` for that game. It isn't combined with it.

## Open questions

- **How much a player may invent.** The universal default is careful on purpose. Trials should check that it doesn't make the review timid at shared-story tables, and that it doesn't push players to invent at GM-led ones.
- **Where the character rule draws the line.** Trials should check that a cautious, quiet or prickly character isn't coached to change, and that a character who pulls against the group is still called out.

## Testing

`SKILL=player-session-review tools/trial-review.sh <transcript> <out-dir> "<request>"` runs the skill with `claude -p` in a clean temp folder. See the GM skill's notes for how the script keeps personal settings out. The request should read like a player's own message and say which character or speaker they are.

Don't take examples in `SKILL.md` or `references/` from a session you test on. The GM skill's trials showed that examples from a test session pull the agent toward that session's findings.

Lessons from the first trial (a Sprawl session 1, December 2026):

- **Quotes held up.** Every quote checked against the transcript was real, though some were stitched together from lines split by the transcription.
- **A "didn't react" finding missed an earlier reaction.** The top item said the character let a reveal pass. But the character had already reacted when the subject first came up, and the reveal came just before the GM ended the session. The skill now says to look for earlier reactions, and not to make a top item of a moment with no room left to act.
- **Early sessions need a gentler comparison.** The player pointed out that in a first session, players are still feeling out the character, so play often differs from what was said at character creation. The comparison was fair but read as a list of what didn't show. The skill now treats early differences as the character finding their shape.

Second run on the same session, after the fixes above:

- **The fixes worked.** It credited the character's earlier reaction, treated planned threads as "not come up yet", and used the player's spelling of names.
- **Steady across both runs:** the bench scene as the high point, the under sector as the character's past going unremarked, and the thin link with one other character.
- **It skimmed the talk after the game ended.** That's where players often say how the session felt to them, so the skill now says to read it.
- **It used a joke as evidence of a stance.** The skill now says not to.

Third run, on a later session (session 3), with all four session transcripts and the rules in the folder, and a casual request that didn't name the file:

- **It found the right transcript** and used the earlier sessions only as background.
- **Reading the post-game talk paid off.** The player said after the game that the character's "let's just go in and fight" call was a mistake. The review made that its first top item, as the skill's rule on the player's own worries says.
- **A keyword search hit the file's summary.** The skill now says to ignore matches inside a summary.
- **The player's rules help at the table.** The player often stepped out of the game to explain rules or suggest moves, including in other players' scenes. The review gave it a light line under Spotlight. In fact, the player had run PbtA games for years and the GM was new to that style, so the help was welcome. The skill now leaves rules help out unless the table showed it was unwelcome.
