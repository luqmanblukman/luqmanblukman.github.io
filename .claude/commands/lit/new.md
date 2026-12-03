---
description: Scaffold a review post (frontmatter only, draft) for a paper
argument-hint: <url | arXiv id>
---
Follow `AGENTS.md`. Input: $ARGUMENTS

1. If the paper isn't in `reviews/reading-list.yml`, run the `/lit:add` steps first.
2. Create `reviews/<today YYYY-MM-DD>-<short-slug>/index.md` containing **only** this frontmatter, filled from the metadata:
   ```yaml
   ---
   title: ""                 # Luqman's title for the review; leave empty
   paper_title: ""
   paper_authors: []        # not `authors`: Quarto treats that as the post author
   venue: ""                 # e.g. "arXiv 2026" or "NeurIPS 2025"
   link: ""
   code_data: ""             # repo/dataset links if the paper gives them; else empty
   area: ""
   date: <today>             # date reviewed
   categories: [paper-review]
   draft: true
   ---
   ```
   Leave the body empty: no headings, no template, no prompts. The structure is his.
3. Find each author's LinkedIn and Google Scholar profile and write `paper_authors` as entries:
   ```yaml
   paper_authors:
     - name: "Igor Labutov"
       linkedin: "https://www.linkedin.com/in/<slug>/"
       scholar: "https://scholar.google.com/citations?user=<id>"
   ```
   Omit a key when no profile is found; never leave an empty string. For **every** author, look for both profiles separately; don't stop because one search came back empty:
   - Get affiliations from the paper's HTML or PDF header first, and search with name + affiliation.
   - Run at least two queries per profile with name variants: full name, without the middle name or initial (e.g. "Albert Sun" for "Albert Yu Sun"), with the middle initial, and the name as written on the paper.
   - Search each site specifically: `site:linkedin.com/in "<name>" <affiliation>` and `site:scholar.google.com "<name>"`. Also search Scholar for the paper title, since co-authors with Scholar profiles get linked from it.
   - Use handles you have already found: a GitHub, X or personal-site handle is often the LinkedIn slug, and personal sites and alphaXiv/OpenReview pages often link to both profiles.
   - Don't assume someone has no Scholar profile because of their role (e.g. a legal engineer or a first-time author).
   - Confirm a match by opening the profile (or its search snippet) and checking that it names the paper's affiliation, a co-author or the paper. A link found only on a data-broker site (ZoomInfo, RocketReach, TheOrg) is unverified: add `# unverified` after it.
   - Watch for people with the same name, and reject profiles whose field or affiliation doesn't fit.

   Then show Luqman a table (author, LinkedIn, Scholar, how each was confirmed), with unresolved authors and unverified links listed explicitly, so he can fill gaps.
4. Leave the paper in the reading list. It's removed when the review is published.
5. Ask whether he wants the paper saved to `.papers/` for offline reading (gitignored). Only download it if he says yes.

End with:
---
**Next step:** Write the review. When you have a full draft, run `/lit:critique <path>`.
