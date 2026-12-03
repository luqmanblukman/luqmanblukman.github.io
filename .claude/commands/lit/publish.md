---
description: Final checks, then publish a review (remove draft, update reading list, commit)
argument-hint: <review path>
---
Follow `AGENTS.md`. Input: $ARGUMENTS

1. Check, and report each as pass/fail:
   - Frontmatter complete: `title`, `paper_title`, `paper_authors`, `venue`, `link`, `area`, `date`.
   - **Growth-ladder gate:** the latest `reviews/_progress.yml` entry for this review has `rung` of 2 or more, **and** its `sha` matches the SHA-256 of the current file with `<!-- critic` lines removed. If the rung is below 2, stop: the review must reach L2 (Accurate reader) before it is published. If the sha differs, the text changed after grading: offer to run `/lit:critique` now.
   - No `TODO` and no HTML comments left in the body. Quarto publishes HTML comments in the page source.
   - `/lit:verify` has been run in this conversation with no "not found" or "misread" left. If it hasn't, offer to run it now.
   - Every `[@key]` citation exists in `references.bib`.
2. If anything fails, stop and list what to fix.
3. If all pass, ask for confirmation. Then:
   - remove `draft: true`
   - set `stage: final` on that latest `_progress.yml` entry
   - remove the paper's entry from `reviews/reading-list.yml`
   - run `quarto render` to confirm it builds
   - commit `content: review <short title>` and push
4. Remind him that the deploy waits for his approval in GitHub Actions.
