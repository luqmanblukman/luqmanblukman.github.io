---
description: Substance review of a written paper review (gaps, challenges, overreach)
argument-hint: <review path>
---
Delegate to the `paper-critic` subagent with this brief:

> Critique the review at `$ARGUMENTS` against the paper in its frontmatter `link`. Read `AGENTS.md` first. Ignore the `paper_authors` frontmatter block (tooling metadata) and any existing `<!-- critic ... -->` comments (output of a previous run).
> 1. **Coverage gaps:** walk the coverage checklist and Pass 1–5 questions. For each area the review omits or treats thinly, write one question. Never supply the missing content.
> 2. **Interpretation:** where the review's reading of the paper differs from what the paper says, quote both and ask what reconciles them.
> 3. **Alternative explanations and overreach:** where the review accepts a result the paper's evidence doesn't fully support, or misses an alternative explanation, raise it as a question with a location.
> Numbered, major/minor, each with a location in the paper. For every point, add a line `Rung: blocks L<n>` (the review can't reach rung n on the Growth ladder until this is resolved) or `Rung: toward L<n>` (evidence for rung n, but not what holds the review back), judged against the review's current grade. Then add a final line `Anchor: "<exact text copied from the review>"`, a short verbatim snippet (5–15 words) that occurs exactly once in the review and marks the passage the point is about. Use `Anchor: none` for points about the review as a whole or about something it omits entirely. 
> 4. **Next-rung gaps:** after grading (step 5), take the rung directly above the grade and go through its criteria one by one. For each criterion the review fails because something is **absent** (not misstated), and that no earlier point already covers, add a point: the question that would draw out the missing piece, tagged `Rung: blocks L<next>`, `Anchor: none`. Only the next rung, never rungs further up. Ask, never supply the content.
> 5. **Grade** the review on the Growth ladder in `AGENTS.md`: one overall rung. Grade only what is written in the review, not what Luqman may know. Rungs are cumulative and "substantially met" is the bar, not perfection. If an earlier version of the review is given below, use the difference between the two versions as evidence for L4's updating criterion. Otherwise L4's updating criterion can't be met yet. End the report with exactly:
> ```
> GRADE: L<n> <name>
> MET: <one line: evidence that this rung's criteria are met, with quotes or locations>
> NEXT: <one line: which criterion of the next rung is not met, in rubric terms only, never content to add>
> ```
> 6. **Strengths:** 2–5 things the review does well, each tied to a quote from the review and, where relevant, a paper location. Name the strength; don't suggest additions.
> Return the report only.

Before delegating, find the review's previous version for the updating criterion: the last committed version (`git show HEAD:<path>`), or a snapshot saved by an earlier run in this conversation. Strip `<!-- critic` lines from it, and if it differs from the current text, add its path to the brief as the earlier version.

Then:

The detailed issues go **only** into the HTML comments. Don't paste the critic's report into the chat.

1. **Annotate the review with HTML comments.** These are the only edits allowed to the review file. Never change, move or delete any of his text.
   - First remove every existing line that starts with `<!-- critic` (output of an earlier run), so annotations never pile up.
   - For each point with an anchor, find the block (paragraph, list item or heading) that contains the anchor text, and insert one line directly after the block's last line, with no blank line in between:
     `<!-- critic #<n> (<major|minor>, <blocks|toward> L<k>, <paper location>): <the point's question(s), condensed to one line> -->`
     Never put `--` inside the comment text.
   - Put points with `Anchor: none` directly after the frontmatter's closing `---` (below the grade lines), one comment line per point in the same format. Put `blocks` points first, so the unanchored work standing between the review and the next rung is at the top.
   - Each comment is a single line, so deleting the `<!-- critic` lines undoes the annotation exactly.
   - Directly after the frontmatter, before the unanchored points, add the grade as three one-line comments:
     `<!-- critic grade: L<n> <name> (run <k>, <date>) -->`, `<!-- critic grade-met: <MET line> -->`, `<!-- critic grade-next: <NEXT line> -->`.
   - If an anchor can't be found exactly once, don't guess: put that point in the top block and add "(anchor not found)".
   - Comments carry only the critic's questions. Never write the missing content or a suggested rewrite into them.
   - Check: deleting all `<!-- critic` lines must give back the review byte-for-byte as it was before this step. Run that check with a script and report the result.
2. **Log the grade.** Append an entry to `reviews/_progress.yml` (create it with a one-line header comment if it's missing) with the fields listed under Growth ladder in `AGENTS.md`. `run` counts earlier entries for the same review, plus one. `stage` is `draft` unless the review is being published. Compute `sha` with a script, over the file with `<!-- critic` lines removed.
3. **Summarise in the chat**, short and scannable, citing comment numbers (`#n`) so each point can be found in the file:
   - **Grade:** the rung and name, with the MET/NEXT reasoning in a sentence or two. Show this review's earlier rungs from the log, if any, next to the new one. If the rung is below L2, say that `/lit:publish` will block until a run grades it L2 or higher.
   - **Strengths:** from the critic's step 6.
   - **Weaknesses:** grouped by theme (e.g. accuracy, missing setup, assessment, calibration), not one bullet per point. List the `blocks L<next>` points first.
   - **Overall:** two or three sentences on where the review stands and what moves it to the next rung, in rubric terms only.
   - **Annotations:** how many comments are inline and how many are in the top block, how many `blocks` points there are for the next rung, and the result of the byte-for-byte check. Remind him that `paper-card.lua` strips `<!-- critic` comments from the rendered page, and that `/lit:publish` still fails while any HTML comment is left in the body.
   Never put rewrites or missing content in the summary.
4. Ask which points (by `#n`) he accepts, rejects (and why) or defers.

End with:
---
**Next step:** Revise it yourself. Use `/lit:probe <path> <area>` to dig into an area, or `/lit:verify <path>` once the claims are settled.
