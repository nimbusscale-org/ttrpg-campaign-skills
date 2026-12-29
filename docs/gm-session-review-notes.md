# gm-session-review: design notes

Notes for people working on the skill. The agent running the skill doesn't read this file.

## Earlier sessions

These follow the player skill, so the two work the same way.

- **Earlier transcripts are searched, never read in full.** Only this session's transcript is read in full. This keeps the cost flat as a campaign grows.
- **Step 6 tells the agent to go looking.** A Codex run in a campaign repo didn't use any of the notes there. Step 6 now says to check for notes and earlier transcripts, and to search them for the people, places and storylines in each part of the review. That includes the strengths and the spotlight, since earlier context can explain why a scene worked or mattered. It used to say "If the GM gave you notes", which could be read as only notes handed over in the chat.
- **Earlier reviews come after the fresh look.** The review picks its top items from this session first, then reads the most recent earlier review in full. It follows up on last time's "Next time" lines in a short "Since last review" section, names patterns across sessions, and avoids repeating the same advice. Earlier reviews can deepen an item but can't add one.
- **Pushback carries over.** GMs often disagree with a finding when they talk a review through. If a note, a memory or the earlier review records that, the next review doesn't coach the same thing again unless the session gives a new reason. When the GM pushes back in the conversation after a review, the agent offers to add a "Your response" note to the saved review. Memories only exist in some apps, but the review file goes wherever the reviews go.
- **The review starts a conversation.** The chat message invites the GM to talk any part of it through.

A chained trial on Mythic Bastionland sessions 1 to 5 (December 2026) tested this. Each run got the earlier transcripts and the reviews from the runs before it. Every run found the earlier reviews without being told, and the "Since last review" sections followed up on the right suggestions. Before session 5, the GM added a "Your response" note to the session 4 review with a fact about the campaign the review couldn't have known. The session 5 review used it, and dropped a finding that earlier trials without the note had made.

## Adding principles for a game

1. Create `skills/gm-session-review/references/<game>.md`, for example `the-sprawl.md`.
2. Give each principle the same shape as `universal.md`: a short description, a **Look for** list (good play and opportunities), **Coaching moves**, and a *Next time* line. The review steps in `SKILL.md` rely on that shape.
3. Add a row for the file to the table in step 2 of `SKILL.md`.

A game's file replaces `universal.md` for that game. It isn't combined with it.

## Open questions

- **Games where the world is set before play.** The universal principles assume the GM shapes the story around the players, as in Powered by the Apocalypse games. In OSR games such as Mythic Bastionland, much of the world is fixed in advance: an NPC only knows what their myth says, and an object's meaning is set. The Mythic Bastionland trials coached changing such facts, such as having NPCs talk about something outside their myth. Options include a principles file for OSR-style games, and a check that coaches how a set fact was presented rather than the fact itself. The problem seemed to fade in later sessions, once the campaign had more to work with.

- **Encourage exciting risks vs. Think dangerously, but telegraph.** Encourage Exciting Risks is the invitation before a decision; Think Dangerously is the follow-through after it. They meet at the telegraph, since a warning can also be an invitation. Keep both for now and merge if reviews show they always say the same thing.

## Testing

`tools/trial-review.sh` runs the skill with `claude -p` in a fresh temp folder that holds only the skill, the transcript, and any extra files you pass (such as a rules folder). It keeps the runner's personal `CLAUDE.md`, settings and memory out, so the output shows the skill's own behavior.

Lessons from the first trials (Mythic Bastionland sessions 4 and 5, December 2026):

- **Don't take examples from a session you test on.** The original rubric's examples came from session 5. They pointed the agent at two of that session's findings (the gems, and a route briefing that offered only dangers). Once they were replaced with invented examples, the route briefing finding showed up in only one of five runs.
- **Which items reach the top varies a lot from run to run.** Strengths and the strongest findings are steady. The third top item often changes. Judge the skill on several runs, not one.
- **Rules pull toward mechanics.** With a rulebook available, one run promoted moments that only mattered under the rules (a permanent scar, a top roll). The skill now says findings come from the transcript, and rules only help follow it.

Two changes tried on Mythic Bastionland session 5 (three runs each, December 2026) made no difference, so they were dropped:

- **Treating a worry as handled once the GM says it worked out.** The GM had worried the duels would drag, then said it worked out. The runs stopped citing the worry, but the argument over the duel's terms stayed a top item in every run.
- **Narrowing the rule that treats setting facts as rules talk,** so that what the GM tells players about the world counts as story. The aim was to bring back the finding about a route briefing that offered only dangers. It didn't come back in any run.
- **Saying a loose principle match doesn't count.** With the check that a top item needs a clear **Look for** match, the argument over the duel's terms stayed a top item in four runs, under three different principles. Each run admitted the match was loose. Adding "if you'd call the match loose or imperfect, it doesn't fit well" didn't change that. One run said outright that the item probably shouldn't have made the top three by the skill's own test, and kept it anyway. A loud moment on the page seems to outweigh the check.
