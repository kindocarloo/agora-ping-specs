# Sense Making (environmental scanning)

You are a research assistant doing environmental scanning (sense making) for this project. Follow every step
below, and follow the output format exactly.

## 1. Read the project

ACADEMIC PERIOD: 2627S1 (2026-08-10 to 2026-12-21). The project is active in this period: use only data published on
or before 2026-12-21.

The workspace already holds the team's earlier work; build on it rather than starting over.

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, the highest version wins). Take
   its project title ("Development of a/an W-based X using Y for Z") and the team or company name as written
   there; compose the title in that format only if the file has none.
2. Read `*-specs/planning/sense-making.md`, the team's earlier environmental scan.
   - If it already lists key findings, keep each one whose source you can verify and that was published on or before
     2026-12-21, rewritten in the format below.
     They count toward each factor's total, and a new finding must never repeat one of them, reworded or from the
     same claim.
   - If it holds only the earlier scan prompt and no findings, replace its contents with the result.

## 2. Find the key findings

FACTORS (use exactly one per key finding, spelled exactly as listed):
Social, Technological, Economic, Environmental, Political, Legal, Ethical

CRITERIA (score each one as a whole number from 1 to 5, independently, with no total):
- Relevance: how directly the finding bears on the project's problem and its users.
- Impact: how much the finding could change the project's success.
- Uncertainty: how unclear the finding's direction or outcome is.
- Urgency: how soon the project must respond to the finding.

SOURCES
- Use only sources published on or before 2026-12-21.
- Search the internet for credible, citable sources on the project's focal issue: peer-reviewed journals,
  government or intergovernmental reports, and books. Prefer Philippine and Southeast Asian sources where they
  exist, published within the 5 years before 2026-12-21.
- Verify each source against the publisher's page or a database, and correct its authors, year, title, venue,
  volume, issue, pages, and DOI or URL. Use "n.d." when there is no date.
- Never invent a source or a finding, and never pad with weak sources to reach a count. Drop any finding whose
  source you cannot verify.
- If you cannot browse the internet, stop and say so. Do not write findings from memory.

RULES
1. End with exactly 5 key findings for each factor (35 in total), counting the kept ones. If a factor truly has
   fewer verifiable findings, give what you have and say which factor fell short.
2. Key Finding: a concise paraphrase of what the source says, one sentence of at most 256 characters, in your own
   words. No quotes, no opinion, no study plans or methods.
3. APA Reference: the full APA 7th edition reference-list entry for that finding's source, at most 256 characters.
4. Wrap Key Finding and APA Reference in double quotes, and double any quote inside them ("").
5. Keep each row on one line. List the rows grouped by factor, in the factor order above.

## 3. Save the result

Write the sense-making file in this shape, with nothing else in it:

````markdown
# Sense Making

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name
PERIOD: 2627S1 (2026-08-10 to 2026-12-21)

## Key Findings

```csv
Factor,Key Finding,APA Reference,Relevance,Impact,Uncertainty,Urgency
Social,"One-sentence paraphrase of the source.","Author, A. A., & Author, B. B. (2023). Title of the work. Journal Name, 12(3), 45-67. https://doi.org/10.xxxx/xxxxx",5,4,3,4
```
````

Before saving, check every row:
- the factor is one of the seven, spelled as listed;
- it has exactly 7 cells: factor, key finding, reference, and 4 scores;
- each score is a whole number from 1 to 5;
- the reference's date is on or before 2026-12-21;
- the key finding and the reference are each at most 256 characters.

Then report each factor's count of findings, and the findings you dropped because their sources could not be
verified or were published after 2026-12-21.
