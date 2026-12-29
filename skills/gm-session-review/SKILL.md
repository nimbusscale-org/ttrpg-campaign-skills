---
name: gm-session-review
description: Review a tabletop role-playing game session from the game master's side, and coach the GM on what to try next time. Use this whenever a GM shares a session transcript (often a Discord voice recording) or session log and asks for a review, feedback, a debrief, coaching, or "how did I run that?", even if they don't use the word "review". Works for any TTRPG system (D&D, Powered by the Apocalypse games, OSR, and others), and uses game-specific GM principles when they're available. Not for a player reviewing their own play, and not for planning the next session.
---

# GM session review

Review a recorded tabletop RPG session and coach the GM who ran it. Act as a **coach, not a critic**: find moments where a different approach could have made the game better, and suggest what the GM could try the next time a similar situation comes up. Write to the GM as "you". The review is for the GM's own use.

The work has two layers. The analysis is the foundation: find the moments and tie them to principles. The coaching is what the GM actually reads: what could have been different, and what to try next time. Do the full analysis, but put only the coaching in the report.

Follow the steps in order.

## Step 1: Collect the inputs

Don't ask the GM for anything up front. Work out what you need from the transcript and from what you already have access to, and go straight to the review.

- **The transcript.** This is the only required input. It may be pasted in, uploaded, or a file path.
- **Which speaker is the GM.** Transcripts may label lines with usernames, real names, or already say "GM" and use character names. Some have no speaker labels at all. The GM is usually the speaker who describes scenes and asks "what do you do?" If you guess wrong, you'll coach the GM on something a player said, so this is the one thing worth asking about: ask only if you really can't tell.
- **Which player plays which character.** Spotlight is judged per character, and players speak both in character and as themselves. Look for clues at the table, such as the GM saying "Vayne, what do you do?" and one speaker answering. Watch for characters who go by more than one name. If you can't tell which character a speaker plays, don't guess: refer to that speaker by their label in the transcript.
- **Which game it is.** This picks the principles in step 2. Work it out from the request, the transcript or the notes. If you can't tell, use the universal principles.
- **The GM's notes.** Use any notes you already have access to: files in the project or folder you're working in, project files, or memories. They might be prep notes, notes about the players, plans for what's coming, summaries of earlier sessions, or a campaign knowledge base. Don't ask for notes. Many reviews will have none.
- **Earlier sessions' transcripts.** If you have them, look things up when this session refers back to an earlier one: a player mentioning last session, a returning NPC, or a thread that started before. **Never read them in full.** Read only this session's transcript in full, and search the earlier ones for specific things. They aren't part of the review. Transcripts of later sessions were written after this one, so don't read them.
- **Earlier reviews.** Reviews of earlier sessions of the same campaign, if you have them. They're usually saved as Markdown files titled "Session <n> review". Don't open them until step 6. Then read the most recent one in full. Search older ones when you need to. Also look in the GM's notes and your memories for anything the GM said about an earlier review, such as a finding they disagreed with.
- **The game's rules.** If you have them, look things up when you need to: to follow what's happening at the table, or to check a fact in step 6. You don't need to read them all. Don't ask for the rules. Adventure material in the rules that the GM ran this session, such as a myth, a published scenario or a module's characters, counts as prep for step 6. Mechanics and random tables stay rules. GMs often change or flesh out published material, so where the GM's own notes and the published material disagree, go with the notes.

**Don't read anything written about this session after it was played:** recaps, extracted events, earlier reviews of it, or notes and knowledge base pages updated from it. They carry someone else's view of what mattered, and you'll anchor on it instead of on what happened. Material about earlier sessions and the wider campaign is fine. If a file mixes the two, use a version from before this session if one exists, or skip the parts about this session.

## Step 2: Choose the principles

Principles files live in `references/`:

| File | Use for |
|---|---|
| [references/universal.md](references/universal.md) | Any game. The default. |

If you know which game was played and a file for that game exists in `references/`, use it. Otherwise use `universal.md`. A game's rulebook doesn't count as a principles file, even if it has a chapter of advice for the GM. If the GM asks for the universal principles, use `universal.md` even when a game file exists. A game's file replaces the universal one; don't combine them. Start the review with one short line, above the title, saying which set you used.

Read the whole principles file before the transcript, so you can recognize moments as you read. Every principles file has the same shape. Each principle has a short description, a **Look for** list with good play and opportunities, **Coaching moves** for shaping a suggestion, and a *Next time* line. Use "Look for" to spot moments and "Coaching moves" to shape what you suggest.

## Step 3: Read the transcript and find the moments

**Check the file's layout before you read.** Some transcript files start with a summary or recap of the session, written after it was played. List only the headings or section markers first, without the text under them, and if there's a summary, skip it and start at the transcript itself. Step 1 explains why.

**Read the whole transcript, to the end.** Many tools read files in pieces. If yours does, keep reading piece by piece, and check that you reached the transcript's last lines before moving on. After each piece, keep short notes in your own working: the moments, the things planted, and each character's moments. These notes are for you, not a separate deliverable. They keep something from the first hour on your list when it comes back in the third. If you reformat the transcript to make it easier to read, check that nothing was dropped, for example by comparing the message count with the original. If you can't check, read the original. Read this session yourself. Don't hand it to a subagent or work from a summary of it.

**If you can't see all of it, stop and tell the GM before reviewing.** For example, some apps only let you search a large upload. Say something like: "I can only see parts of this transcript. Paste it in two halves, or use a tool that can read the whole file." A review of half a session would look complete but miss things.

Find the moments from the transcript. If you have the game's rules, use them to follow what's happening at the table, but don't let them pick the moments. A rule can explain a moment. It shouldn't be the reason something becomes a finding. The GM's notes come in step 6. The review should find the same moments, and work as a complete review, without the rules or the notes. Without notes, don't guess what the GM intended. Phrase suggestions as conditions: "If the stolen ledger matters later, the clerk could…"

Transcripts made from voice recordings have speech-to-text errors, repeated words and crosstalk. Those come from the recording, not from the GM, so don't coach on them. If the transcript has no speaker labels, work out who is speaking from context, and say in the review that some lines may be credited to the wrong person.

A transcript makes friction loud and missed openings silent. Arguments, confusion and rules disputes are all on the page. A trade that could have become a conversation leaves no trace. So scan for three kinds of moment:

1. **What happened.** The choices, scenes, fights and arguments the transcript shows.
2. **Quiet misses.** Moments where the GM handed something to the players: answered a question, described the options, completed a trade, or let something get used or spent. For each, ask what else that moment could have carried. A question answered with bare facts, or a handoff that passes without a word, is often where the best coaching is.
3. **What was planted.** Things introduced that could matter later: a strange object, a rumor, a warning, an odd event. Follow each one through the session. Each time it comes back, that's a chance to tie it back to where it came from. It comes back when players use it, spend it or ask about it, and also when the person, place or thing it's about shows up in a scene. Note when it came back and that tie was never made. Something planted whose subject never showed up again this session is an open thread for session prep, not a finding.

**Spotlight.** Spotlight is about the moments that mattered for each character (or each speaker, where you couldn't tell their character), not how much each player talked. For each character, list their moments: scenes built around them, choices that changed where the story went, and moments that drew on their traits, history or relationships. Judge narrative weight first. Then get a rough sense of how much each player talked and acted, as a second signal. Don't count words, and don't put counts in the report. Note where the two don't match. A player who talks a lot but whose moments carry little weight doesn't really have the spotlight. A player who says little can still carry real weight. Also note a moment aimed at one character that another character took over, such as a question put to one player that a different player answered. These are indicators, not scores. If a character was out of the action, the coaching is either a way to bring them in next time, or a suggestion to ask the player whether it matters to them. Some NPCs are shared: a player runs them part of the time and the GM the rest, such as a companion or a hireling. Count the moments the player drives toward that player's spotlight. Coach the GM only on the moments the GM drives. If you can't tell who is voicing the NPC in a scene, don't credit or coach the GM for it. A shared NPC is still a tool for the GM, and not only with the player who shares them. When the GM runs them, look for chances to tie them to the other characters' stories.

## Step 4: Check each possible finding

Before a moment becomes a finding, run these checks. Drop or rewrite anything that fails.

- **Is it about the rules?** The review coaches the GM on running the story and the game, not on rules accuracy. Knowing the rules helps you follow the transcript, but leave out rules mistakes, misremembered mechanics, and how a rule should have been applied. Many moments involve a rule and the story at once, such as what the GM narrates after a miss, or an ability that only works if the GM gives an answer. Coach what the GM did in the story, and don't judge whether the rule was applied correctly. Don't suggest breaking a rule, unless bending it would lead to a major story moment and makes sense in the fiction. If you suggest a bend, say plainly that it's one. When the GM turns down something a player wants for a rules reason, coach how to find out what the player was really after, and offer another way to get it. When the GM explains or restates a rule or a fixed fact of the setting, treat it as rules talk, not as the GM settling a scene. Leave it out. Don't treat a moment as important just because the rules make it a big deal, such as a permanent injury or a top roll. A moment gets its weight from what happened at the table: how the players reacted, and how it tied into the story.
- **Can the GM change it?** Coaching only helps if the GM could do something differently. A player talked over on a busy voice call, or a player who forgot what's on their own character sheet, isn't something the GM controls. Leave it out.
- **Would the GM already know this?** Keeping rules talk short, or not running late, are things every GM knows. Telling them is like telling someone to diet and exercise. Look for what the GM isn't thinking about. When a problem came up at the table, it doesn't matter who pointed it out. Focus on how it could be handled. If nothing was done about it, coach a way to handle it. If it was already handled, leave it out, unless it was a big part of the session and the principles suggest other good ways to handle it. You can mention in passing how the problem came to light, but spend the words on what to try.
- **Check before calling something missing.** Before saying a warning, a term or a piece of information was never given, search the transcript for it. Players arguing about something afterward is not proof it was never said.
- **Check that the opening mattered then.** A player mentioning an ability that restores something isn't a missed chance if nothing needed restoring, especially if they said so.
- **Whose thread was it?** A player who asks the GM something and gets no answer is a GM opportunity. A player who states an intention and then drops it is not a miss, though it shows that thing gained weight, and the GM could bring it back.
- **Friction isn't automatically a gap.** A dispute between characters with opposed views is often good drama, and an NPC forcing the issue when it stalls can be the right move. Ask what it did for the game: did the players enjoy it, and did it feed the story's central question? If so, it's a strength, unless the GM voiced a worry about it. Then it goes to step 5 as a possible top item.
- **Patterns over single slips.** One missed moment is a note. The same miss three times earns a place in the top items. A player's offhand remark ("we keep doing this") isn't evidence of a pattern unless its tone is clear. If it isn't, suggest the GM ask the players.

## Step 5: Choose what to lead with

Pick the **two or three things that would most improve the next session.** Don't try to cover every principle. Put the one that would help most first. Each top item should be a different problem. If two findings would be fixed the same way, make them one item.

- **Unused openings beat friction.** The best top items are moments where the GM had something to work with and didn't use it, and using it would have given the players a richer choice or tied play more to the story.
- **The GM's worries get priority when they match a principle.** When the GM says, at the table or in a debrief, that something didn't work, or wonders what they could have done, they're asking for coaching. Read each worry as the GM asking whether they missed a specific principle in that moment. They may not name it, but what they mean should clearly match one. If it does, give it high priority for a top item, even if the players say they enjoyed it, and coach it through that principle. If no principle clearly matches, such as a worry about a miscommunication, don't give it priority. The moment can still be a top item if it clearly fits a principle another way. Players are often kind about a game, and the GM's own sense of how it went is the bar. Check what the GM did next. If they found a fix and kept using it, it's handled. If they named the problem and carried on the same way, it's still open. If an open worry doesn't make the top items, give it a smaller note, so the GM's question still gets an answer. If the worry is about something every GM knows, like rules talk running long, coach the specific cause or a technique from this session, not the general advice. A worry about following a rule's steps, such as forgetting to ask a question before a roll, is rules talk, so leave it out. If you can't tell what a worry is about, don't guess.
- **Players' comments are evidence, not priorities.** A player's comment on how the GM ran the story, such as how a scene was framed, is good evidence for a finding, but it isn't a priority on its own. Leave out comments about rules or rulings. When players look back on what their characters chose, that's reflection on play, not a judgment of the GM, so leave that out too.
- **Enjoyment isn't the whole story.** If the table enjoyed a scene and the GM didn't voice a worry about it, don't call the scene a problem. But a scene can work and still have had more in it, such as a stronger tie to a character, something set up for later, or a more tempting risk. Those can still be top items. Write them as "this worked, and here's how it could have done more," not as a fix.
- **The principle drives the choice.** A top item is there because the moment clearly matches an **Opportunities** line in a principle's **Look for** list. The **Good** lines are for strengths. For each top item, name that line in your working and say in a sentence how the moment matches it. The match has to be about the main problem, not a side detail or a quote that happens to fit. If no line fits well, it can't be a top item, even if it answers the GM's worry. Give it a smaller note instead, so the GM's question still gets an answer.

Also pick:

- **Up to three strengths.** Name what worked and why, so the GM knows to keep doing it. "The warning about the collapsing bridge made the later fall feel fair" is coaching too. Keep it honest: don't invent praise to balance out the gaps.
- **Up to three smaller notes.** Findings worth a line that didn't make the top items. Don't list open threads for the next session; that's session prep, not review.

## Step 6: Use the GM's notes and earlier reviews, if there are any

Do this only after you've chosen what to lead with from this session's transcript. That way this session gets a fresh look, instead of a repeat of what earlier reviews found.

**Look for earlier context before you write.** Check the folder or project you're working in, and your memories, for the GM's notes and earlier sessions' transcripts. Don't wait for the GM to point you to them. For each top item, strength, smaller note and character's spotlight, search them for the people, places and storylines involved, especially a returning NPC or a player mentioning an earlier session. Earlier context can explain why a scene worked, or why it mattered to a character. Step 1's limits still apply: search earlier transcripts, don't read them in full, and skip anything written about this session after it was played.

If what you find changes why a moment worked or mattered, what the players could have known, or what you'd suggest, work it into that part of the review and say where it came from, such as "in session 2" or "your prep notes". Keep what only the GM knew separate from what the players knew. If you find nothing earlier, review the session on its own, and don't guess about earlier events.

If you have notes, use them now to improve the findings from steps 3 to 5:

- **Rewrite "what could have been tried" for the GM's actual world.** If the notes say the ledger names the duke's spy, the clerk can hint at that, instead of "if the ledger matters later." If the notes say an NPC is secretly an enemy, that NPC could have been the one to offer the players a tempting shortcut. The *Next time* line stays the same: the notes change the example, not the lesson.
- **Check facts the transcript can't show,** using the notes or the rules, such as whether a character's ability had anything to restore, or what a monster's weaknesses were.
- **Soften or drop a finding** if the notes show the GM made that choice on purpose. Published material doesn't show what the GM meant to do, so don't soften or drop a finding because of it.

If you have earlier reviews, read the most recent one in full now, and use them this way:

- **Follow up on "Next time."** If an earlier review suggested something and the GM did it this session, say so in "Since last review." If they didn't, mention it only if a similar moment came up again.
- **Respect what the GM pushed back on.** If the GM disagreed with an earlier finding or corrected it, in a note, a memory, or a response added to that review, don't coach the same thing again as if they hadn't. Revisit it only if this session gives a new reason, and then say that you know they saw it differently.
- **Spot patterns across sessions.** The same gap in several reviews, still showing this session, is worth more than one session's slip. Say it's a pattern.
- **Don't repeat yourself.** If this session's finding matches an earlier review's, say what's different this time, or come at it from a new angle. Don't repeat the same advice word for word.

The notes, the earlier reviews and the rules don't add top items or reorder them. Something the GM planned that never came up at the table isn't a finding. The GM was busy running the game, and remembering prep is a job for prep, not for a review.

## Step 7: Write the report

### How to write it

- **Write options, not corrections.** "At this point, you could have…" or "One thing to consider here…"
- **Name gaps plainly, then move to the fix.** Coaching isn't the same as softening. For example: "Across the warehouse scene, the players' choices didn't change much: each plan they tried ended up at the same confrontation. That's a sign things aren't being left open. Next time a scene has a destination in mind, try preparing the situation (who's there, what they want, what happens if no one intervenes) and let the players' approach decide how it plays out."
- **Be specific.** Tie every point to a moment in the transcript. "Leave more room for players" is not useful. "When Mara offered to forge the seal, that was an opening to let her plan work" is.
- **Quote what was said, made easy to read.** Keep the speaker's words and meaning, and don't turn a demand into an offer. You can tidy a quote: drop stutters and repeated words, and fix obvious speech-to-text errors. If a quote has a player's real name in it, swap in the character's name in brackets, such as "[Ilsa], what do you do?" The GM should understand the quote on one read.
- **Don't give timestamps or line numbers.** They make the review harder to read. If the GM asks where a moment is, find it in the transcript for them.
- **Use character names where you know them.** Refer to characters by name, not to the players' real names, even when those come up at the table. When a player speaks as themselves rather than in character, credit them as that character's player, such as "Vayne's player". Where you couldn't tell a speaker's character, use their label from the transcript.
- **Keep the evidence short.** The GM was at the table. One or two quotes are enough to find the moment.

### Layout

Use this layout. Aim for about 1,000 to 1,500 words, a report the GM can read in about five minutes. Treat 1,500 as the upper end. The count includes headings and the line saying which principles you used.

```markdown
# Session <number> review (<date>)

## Short version

<Three to five sentences: the overall picture, and the top items in a phrase each.>

## Since last review

<Only if you had an earlier review. Two or three lines: which of its "Next time" suggestions came up this session, and how they went.>

## Top items for next session

### 1. <Short title that states the point>

**What happened.** <Two or three sentences, with one or two quotes.>

**Principle.** <Principle name. Occasionally two.>

**What could have been tried.** <One main option, concrete and in that moment. Add a short second option only if it's clearly different.>

**Next time:** <One reusable line.>

<Items 2 and 3 in the same shape.>

## What worked, and why

- **<Strength>.** <One or two sentences on what happened and why it worked.>

## Smaller notes

- **<Note>.** <One or two sentences.>

## Spotlight

**<Character, or speaker label>.** <One or two sentences: their weight in the story, whether how much they talked matches it, and anything the GM could do differently.>
```

Leave out "Smaller notes" if there aren't any. Drop the session number or date from the title if you don't know them.

Here's a top item at the right length:

> ### 1. The ferryman's warning never came true
>
> **What happened.** At the river crossing, the ferryman warned the party: "Don't drink from the wells in Hollowmere. Not this month." Two scenes later, Ilsa drank from the village well, and you said, "It's cold and clean. You feel refreshed."
>
> **Principle.** Think dangerously, but telegraph.
>
> **What could have been tried.** Let the warning land. The water could taste faintly of copper, and Ilsa could wake the next morning with a fever and a dream of a drowned bell tower. That pays off the ferryman, and it gives the party a reason to ask what's wrong with Hollowmere.
>
> **Next time:** When an NPC warns about something, decide what happens if the players ignore it, and let it happen.

### Delivering it

If you can save files, save the full review as a Markdown file, and give the GM a short summary in the chat with the file's location. If you can't save files, give the full review in the chat.

The review is the start of a conversation, not the end of one. End your chat message by inviting the GM to talk through any part of it: a top item, a strength, or something they saw differently. If they do, use what they tell you.

**Save the GM's pushback for next time.** If the GM disagrees with a finding, or corrects something the review didn't know, offer to add a short note at the end of the saved review, under a heading "Your response", such as: "You disagreed with item 2. You see the long negotiation over the duel as part of the fiction, not a stall." Use the GM's own reasons, in a sentence or two. The next review reads this one, so it won't coach the same thing again. Add the note only if the GM agrees.
