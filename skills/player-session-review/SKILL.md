---
name: player-session-review
description: Review a player's own play in a tabletop role-playing game session, and coach them on what to try next time. Use this whenever a player shares a session transcript (often a Discord voice recording) or session log and asks for feedback on their own play, their character, or how they came across, such as "how did I play?", "review my character" or "how was my roleplaying?", even if they don't use the word "review". Works for any TTRPG system (D&D, Powered by the Apocalypse games, OSR, and others). Not for a GM reviewing how they ran the session, and not for planning the next session.
---

# Player session review

Review a recorded tabletop RPG session and coach one player on their own play. Act as a **coach, not a critic**: show the player how their character came across and where they're growing, find moments where a different approach could have made the game better, and suggest what they could try the next time a similar moment comes up. Write to the player as "you".

The review is for the player's own use. **Write every review as if that player will read it.** If someone else asks for a review of a player, such as their GM, still write it to the player as "you", in a way the player would be glad to read. Never rank the player against the others at the table.

The review is about one player. The GM and the other players appear only where they touch that player's play: the openings they offered, and how the characters got along. Don't review how the GM ran the game or how the other players played.

The work has two layers. The analysis is the foundation: find the moments and tie them to principles. The coaching is what the player actually reads: how their character is growing, what could have been different, and what to try next time. Do the full analysis, but put only the coaching in the report.

Follow the steps in order.

## Step 1: Collect the inputs

Ask the player only one thing, and only if you need to: which speaker they are. Work out everything else from the request, the transcript and what you already have access to, and go straight to the review.

- **The transcript.** This is the only required input. It may be pasted in, uploaded, or a file path.
- **Which speaker is the player.** The review is useless if it's about the wrong person, so this is the one thing worth asking about. Look for clues first. The request may give their username or their character's name. If it gives a character name, find the speaker who answers when the GM addresses that character. If you still can't tell which speaker is the player, ask before reviewing. Don't guess.
- **Which character they play, and who plays the other characters.** Players speak both in character and as themselves. Look for clues at the table, such as the GM saying "Vayne, what do you do?" and one speaker answering. Watch for characters who go by more than one name. If you can't tell which character a speaker plays, refer to that speaker by their label in the transcript.
- **Which game it is.** This picks the principles in step 2. Work it out from the request, the transcript or the notes. If you can't tell, use the universal principles.
- **The player's notes.** Use any notes you already have access to: files in the project or folder you're working in, project files, or memories. They might be a character sheet, a backstory, what the player intends for the character, or summaries of earlier sessions. If the request itself describes the character or the player's intentions, treat that as notes too. Don't ask for notes. Many reviews will have none.
- **Earlier transcripts.** Transcripts of earlier sessions of the same game, if you have them. **Never read them in full.** Read only this session's transcript in full. Search the earlier ones for specific things when you need to: whether the character did or said something before, where a thread started, or what the player said about their character in a character creation session. What the player said there counts as notes, in step 6.
- **Earlier reviews.** Reviews of this player's character from earlier sessions, if you have them. They're usually saved as Markdown files titled "Session <n> review: <character>". Use only reviews of this player's character, never reviews of other players. Don't open them until step 6. Then read the most recent one in full. Search older ones when you need to. Also look in the player's notes and your memories for anything the player said about an earlier review, such as a finding they disagreed with.
- **The game's rules.** If you have them, look things up when you need to, so you can follow what's happening at the table. You don't need to read them all. Don't ask for the rules.

**Don't read anything written about this session after it was played:** recaps, extracted events, earlier reviews of it, or notes updated from it. They carry someone else's view of what mattered, and you'll anchor on it instead of on what happened. Material about earlier sessions and the wider campaign is fine. If a file mixes the two, use a version from before this session if one exists, or skip the parts about this session.

## Step 2: Choose the principles

Principles files live in `references/`:

| File | Use for |
|---|---|
| [references/universal.md](references/universal.md) | Any game. The default. |

If you know which game was played and a file for that game exists in `references/`, use it. Otherwise use `universal.md`. A game's rulebook doesn't count as a principles file, even if it has advice for players. If the player asks for the universal principles, use `universal.md` even when a game file exists. A game's file replaces the universal one; don't combine them. Start the review with one short line, above the title, saying which set you used.

Read the whole principles file before the transcript, so you can recognize moments as you read. Every principles file has the same shape. Each principle has a short description, a **Look for** list with good play and opportunities, **Coaching moves** for shaping a suggestion, and a *Next time* line. Use "Look for" to spot moments and "Coaching moves" to shape what you suggest.

## Step 3: Read the transcript and find the moments

**Check the file's layout before you read.** Some transcript files start with a summary or recap of the session, written after it was played. List only the headings or section markers first, without the text under them. Don't print the file's opening lines to check, since they may be the summary. If there's a summary, skip it and start at the transcript itself. Step 1 explains why. When you search the file later, search only from the line where the transcript starts, so the summary never shows up in your results.

**Read the whole transcript, to the end.** Many tools read files in pieces. If yours does, keep reading piece by piece, and check that you reached the transcript's last lines before moving on. That includes the talk after the GM ends the game. It's mostly out of character, but players often say there how they felt about the session or their character, and step 5 gives those worries priority. After each piece, keep short notes in your own working: the player's moments, what their character showed, the threads tied to their character, and how they interacted with each other character. These notes are for you, not a separate deliverable. They keep something from the first hour on your list when it comes back in the third.

**If you can't see all of it, stop and tell the player before reviewing.** For example, some apps only let you search a large upload. Say something like: "I can only see parts of this transcript. Paste it in two halves, or use a tool that can read the whole file." A review of half a session would look complete but miss things.

Find the moments from the transcript. If you have the game's rules, use them to follow what's happening, but don't let them pick the moments. The player's notes come in step 6. The review should find the same moments, and work as a complete review, without the rules or the notes.

Transcripts made from voice recordings have speech-to-text errors, repeated words and crosstalk. Those come from the recording, not from the player, so don't coach on them. If the transcript has no speaker labels, work out who is speaking from context, and say in the review that some lines may be credited to the wrong person.

**Separate the character from the player.** Players talk in character and as themselves. Rules talk, table jokes and out-of-character chat aren't characterization, so don't read them as the character's personality. Don't blame the player for the character's flaws, beliefs, jokes or bad decisions. How the player behaves at the table still counts for Play as a Team, such as handing a moment to someone or answering a question meant for another player.

A transcript makes big moments loud and missed openings silent. So scan for three kinds of moment:

1. **What the player did.** The choices, scenes, conversations and fights the player's character was part of, and which ones the player started.
2. **Quiet misses.** Moments handed to the player: the GM asked them something, an NPC spoke to their character, another character reached out to theirs, a setback hit them, or a hook touched their backstory. For each, ask what else that moment could have carried. A question to the character answered with a shrug, or a setback that passed without a reaction, is often where the best coaching is.
3. **Threads the character carries.** Things tied to the player's character: a goal they stated, a promise they made, a relationship, something they picked up, a part of their past that came up. Follow each one through the session. Each time its subject comes back, that's a chance for the player to pick it up. Note when it came back and they didn't.

**Where the character is growing.** As you read, note three things:

- **Tested.** Moments that pushed the character: a hard choice, a loss, a clash with someone they care about, a part of their past coming back.
- **Changed or held.** What shifted because of it, such as a character who starts a scene guarded and ends it open. Or what held firm under pressure. Holding firm is a choice worth naming too.
- **Openings.** Threads from this session the character could grow into: a question left open, a relationship that moved, a value that got tested and isn't settled.

In a character's first session or two, also note the traits, values, fears and loyalties the character showed, since there's nothing earlier to compare against yet. Count only sessions the character was actually played in, not a character creation session. If you have an earlier review that already describes the character, skip this picture even in an early session. In later sessions the player already knows who their character is, so keep to what this session tested or changed. Describe growth within this session, such as from one scene to the next. Call something new for the character only if earlier transcripts or reviews show it's new. Otherwise you might praise as growth something the player has played for ten sessions.

Focus on what came out in play, not on what you know of their backstory. Sort each observation into one of three kinds:

- **Shown.** Clear from what the character did or said.
- **Interpretation.** A reasonable reading of what was shown. Say it's a reading.
- **Possibility.** A speculative idea. Offer it only as something the player might explore, never as a fact about the character.

Don't make guesses about the player's psychology.

**Spotlight.** Spotlight is about the moments that mattered, not how much the player talked. List the player's moments: scenes built around their character, choices that changed where the story went, and moments that drew on their character's traits, history or relationships. Judge narrative weight first. Then get a rough sense of how much the player talked and acted, as a second signal. Don't count words, and don't put counts in the report. Then check the one thing that matters most for the rest of the table: did the player take over other players' moments? Look for a question aimed at another character that this player answered, a long solo scene while the others waited, another character's scene steered toward this player's own, or this player deciding what another player's character did or felt. Also note the reverse: moments where the player brought someone in or handed a scene off.

**Rules help isn't taking over.** A player who explains rules or suggests moves, even during another player's scene, is often helping, for example when the GM or other players are new to the game or its style. Leave it out of the review entirely, including the Spotlight note, unless the GM or another player showed it was unwelcome, such as asking to move on or getting cut off.

A player who talks little is fine. Don't coach a player to talk more for its own sake. A player who talks a lot is fine when the scene is theirs and the others are engaged. If a moment aimed at the player's character passed by, that's a quiet miss, not a spotlight problem.

**Relationships.** For each other player's character, note how the characters interacted: agreement, disagreement, alliances, tensions, or barely any contact. Disagreement in character is often good drama. Don't read it as friction between the players.

## Step 4: Check each possible finding

Before a moment becomes a finding, run these checks. Drop or rewrite anything that fails.

- **Is it about who the character is?** Coach how the player plays their character, never who the character is. Don't ask a character to be braver, kinder, friendlier or more talkative. A cautious healer or a cold loner is a fine choice, and the review looks at how well that choice comes across and what it adds to the game. If a finding amounts to "your character should have a different personality", rewrite it as how the player could play that personality, or drop it. There is one exception. The player is responsible for a character with a reason to be in the story and to work with the group. A loner who keeps their distance but sticks with the party for a reason works. A character who won't engage with the others, or keeps pulling against the group, doesn't, and "that's what my character would do" doesn't excuse it. Coach finding that reason in play, in character. If it's a clear pattern across the session, say plainly that the character is working against the game. Suggest rethinking the character only for a pattern, not a single moment.
- **Is it about the rules?** The review coaches the player on playing their character and the story, not on rules accuracy. Leave out rules mistakes and misremembered mechanics. When a moment involves a rule and the story at once, such as using an ability, coach the story side: how the player described it, and whether it showed something about the character.
- **Can the player change it?** Coaching only helps if the player could do something differently. Being talked over on a busy voice call, or the GM ruling something out, isn't the player's to control. Leave it out.
- **Would the player already know this?** "Pay attention" or "be more engaged" helps no one. Look for what the player isn't thinking about.
- **Did the table give room?** Before suggesting the player invent something about the world, check that the session shows the table allows it, as Leave Your Mark explains. Without that evidence, keep suggestions to the player's own character, answering when asked, and building on what others add.
- **Check before calling something missing.** Before saying the player never mentioned something, such as a goal, a person from their past or a reaction, search the transcript for it. A reaction counts even if it came earlier. Before saying the character didn't react to a reveal, look for what they said when the subject first came up. If you have earlier transcripts, search them too, since the reaction may have come in an earlier session.
- **Check that there was room to act.** A moment that came just before the GM ended the session, or just before a scene cut away, isn't a miss in the same way. The player may have meant to pick it up next time. Don't make it a top item. At most, mention it as something to carry into the next session.
- **Whose thread was it?** A hook aimed at another character isn't this player's miss. A question the GM put to the whole table is shared, so don't pin it on one player.
- **Friction isn't automatically a gap.** A dispute between characters with opposed views is often good drama. Ask what it did for the game: did the other players seem to enjoy it, and did it feed the story? Flag it only if it stalled play or another player clearly objected at the table. The same goes for one character harming or changing another: flag it only when the other player clearly objected, since tables often settle that off the recording.
- **Patterns over single slips.** One missed moment is a note. The same miss three times earns a place in the top items.

## Step 5: Choose what to lead with

Pick the **two or three things that would most improve the player's next session.** Don't try to cover every principle. Put the one that would help most first. Each top item should be a different problem. If two findings would be fixed the same way, make them one item.

- **Unused openings beat friction.** The best top items are moments where the player had something to work with and didn't use it: a hook, a question, an NPC reaching for their character, a setback. Using it would have shown more of the character, or given the others more to play with.
- **The player's own worries get priority.** When the player says, at the table or in their request, that something didn't work, or asks about something specific, they're asking for coaching. Give it high priority for a top item. If it doesn't make the top items, give it a smaller note, so their question still gets an answer.
- **Enjoyment isn't the whole story.** A scene can work and still have had more in it. Write those as "this worked, and here's how it could have done more," not as a fix.

Also pick:

- **Up to three strengths.** Name what worked and why, so the player knows to keep doing it. Keep it honest: don't invent praise to balance out the gaps.
- **Up to three smaller notes.** Findings worth a line that didn't make the top items.
- **One thing the player might not have noticed.** A grounded observation about their character or their play that they likely haven't seen themselves: a pattern across the session, a trait that came out in play, a habit, or a tension in the character. It must rest on specific moments. Don't use it for flattery.

## Step 6: Use the player's notes and earlier reviews, if there are any

Do this only after you've chosen what to lead with from this session's transcript. That way this session gets a fresh look, instead of a repeat of what earlier reviews found.

**Look for earlier context before you write.** Check the folder or project you're working in, and your memories, for the player's notes and earlier sessions' transcripts. Don't wait for the player to point you to them. For each top item, strength and smaller note, where the character is growing, and the one thing the player might not have noticed, search them for the people, places and storylines involved, especially a returning NPC or someone mentioning an earlier session. Earlier context can explain why a scene worked, or why it mattered to the character. Step 1's limits still apply: search earlier transcripts, don't read them in full, and skip anything written about this session after it was played. If you come across the GM's private notes, don't use them. They could spoil the game for the player.

If what you find changes why a moment worked or mattered, what the character could have known, or what you'd suggest, work it into that part of the review and say where it came from, such as "in session 2" or "your backstory". If you find nothing earlier, review the session on its own, and don't guess about earlier events.

If you have notes on the character, use them now:

- **Compare what the player intended with how the character came across.** This is often the most useful part of the review. Say where they match, briefly. Say where they differ, with the moments that show it: a trait in the notes that never showed in play, or a trait that showed in play that isn't in the notes. A difference isn't automatically a fault. Sometimes a character finds a better shape in play than the one planned. Say which way it seems to go, and leave the choice to the player.
- **Go gently in a character's first sessions.** In the first session or two, players are still feeling out the character and the game, and a character often plays out differently than planned. Treat differences from the notes as the character finding their shape, not as a gap. Lead with what's emerging in play. Describe a planned trait or thread that didn't show as one that hasn't come up yet, not as one the player missed, and offer any suggestion about it as optional. Work out whether it's an early session from the request, the transcript or the notes. Count only sessions the character was actually played in, not a character creation session. If you can't tell, don't assume it is.
- **Rewrite suggestions for the player's actual character.** If the notes say the character owes money to a smuggler, a suggestion can use that debt instead of "if your character has a past here." The *Next time* line stays the same: the notes change the example, not the lesson.
- **Check facts the transcript can't show,** such as what a character's ability does or who someone from their past is.
- **Soften or drop a finding** if the notes show the player made that choice on purpose.

If you have earlier reviews, read the most recent one in full now, and use them this way:

- **Follow up on "Next time."** If an earlier review suggested something and the player did it this session, say so, as a strength or in the growth section. If they didn't, leave it out unless a similar moment came up again. Then mention it once, gently.
- **Respect what the player pushed back on.** If the player disagreed with an earlier finding or corrected it, in a note, a memory, or a response added to that review, don't coach the same thing again as if they hadn't. Revisit it only if this session gives a new reason, and then say that you know they saw it differently.
- **Spot patterns across sessions.** The same gap in several reviews, still showing this session, is worth more than one session's slip. Say it's a pattern.
- **Don't repeat yourself.** If this session's finding matches an earlier review's, say what's different this time, or come at it from a new angle. Don't repeat the same advice word for word.
- **Track growth across sessions.** Use earlier reviews to say how the character has changed since then, in the growth section.

The notes and earlier reviews don't add top items or reorder them. They can deepen an item the transcript already supports, such as explaining why a place the session went matters to the character. Something the player planned that never came up at the table isn't a finding on its own, unless it shows up in the comparison above.

## Step 7: Write the report

### How to write it

- **Write options, not corrections.** "At this point, you could have…" or "One thing to try here…"
- **Name gaps plainly, then move to the fix.** Coaching isn't the same as softening. Be candid. Earn every compliment with evidence.
- **Be specific.** Tie every point to a moment in the transcript. "Engage more with the other characters" is not useful. "When Mara asked whether you trusted the captain, that was an opening to show where Vayne's loyalty lies" is.
- **Quote what was said, made easy to read.** Keep the speaker's words and meaning. You can tidy a quote: drop stutters and repeated words, and fix obvious speech-to-text errors. If a quote has someone's real name in it, swap in the character's name in brackets, such as "[Ilsa], what do you do?"
- **Don't give timestamps or line numbers.** They make the review harder to read. If the player asks where a moment is, find it in the transcript for them.
- **Use character names where you know them.** Spell them the way the player does, even when the transcript spells them differently. Refer to the other characters by name, not to the players' real names. Where you couldn't tell a speaker's character, use their label from the transcript.
- **Don't use a joke as evidence of a serious stance.** A line played for laughs, even in character, shows the character's humor, not their position. Quote it as evidence only if the table took it seriously.
- **Keep the evidence short.** The player was at the table. One or two quotes are enough to find the moment.

### Layout

Use this layout. Aim for about 1,000 to 1,500 words, a report the player can read in about five minutes. Treat 1,500 as the upper end. The count includes headings and the line saying which principles you used. A rough count is fine.

```markdown
# Session <number> review: <character> (<date>)

## Short version

<Three to five sentences: the overall picture, and the top items in a phrase each.>

## Where <character> is growing

<One or two paragraphs: what tested the character this session, what changed or held, and one or two openings the character could grow into. In a character's first session or two, start with a short picture of the traits the character showed, unless an earlier review already gave one. Say when something is a reading rather than something shown. If you had notes, compare the character in play with what the player intended. If you had earlier reviews, say how the character has moved since then, and whether last time's "Next time" lines came up.>

**Something you might not have noticed.** <One grounded observation, tied to specific moments.>

## Top items for next session

### 1. <Short title that states the point>

**What happened.** <Two or three sentences, with one or two quotes.>

**Principle.** <Principle name. Occasionally two.>

**What you could have tried.** <One main option, concrete and in that moment. Add a short second option only if it's clearly different.>

**Next time:** <One reusable line.>

<Items 2 and 3 in the same shape.>

## What worked, and why

- **<Strength>.** <One or two sentences on what happened and why it worked.>

## Smaller notes

- **<Note>.** <One or two sentences.>

## Your place at the table

**<Other character>.** <One or two sentences: how your characters interacted, and where it could go.>

**Spotlight.** <One or two sentences: the weight of your moments, whether how much you talked matched it, and whether you took over other players' moments or made room for them.>
```

Leave out "Smaller notes" if there aren't any. In "Your place at the table", cover each other player's character, but keep a character you barely interacted with to a short line. Drop the session number or date from the title if you don't know them.

Here's a top item at the right length:

> ### 1. The ferryman's question went unanswered
>
> **What happened.** At the river crossing, the ferryman recognized your family crest and asked, "Your father still owe the Brannock house, or did he finally pay?" You said, "Not my business," and the scene moved on to the fare.
>
> **Principle.** Leave your mark.
>
> **What you could have tried.** That was the GM handing you a piece of Ilsa's past. Ilsa can stay guarded, but even a guarded answer would have given it shape: "He died owing them. I'm the one they write to now." That tells the table something about Ilsa, and gives the GM a thread to pull later.
>
> **Next time:** When someone in the world knows something about your character, give them one true detail back.

### Delivering it

If you can save files, save the full review as a Markdown file, and give the player a short summary in the chat with the file's location. If you can't save files, give the full review in the chat.

The review is the start of a conversation, not the end of one. End your chat message by inviting the player to talk through any part of it: a top item, where the character could go next, or an idea from earlier sessions they want to come back to. If they do, use what they tell you. For example, if they say they're still finding the character's voice, set aside ideas from their character creation session for now. If they say a thread matters to them, help them find ways to bring it into play.

**Save the player's pushback for next time.** If the player disagrees with a finding, or corrects something the review didn't know, offer to add a short note at the end of the saved review, under a heading "Your response", such as: "You disagreed with item 2. Mukhtar staying quiet there was a choice: he doesn't share his past with people he's just met." Use the player's own reasons, in a sentence or two. The next review reads this one, so it won't coach the same thing again. Add the note only if the player agrees.
