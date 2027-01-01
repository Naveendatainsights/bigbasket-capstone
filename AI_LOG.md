\# AI Usage Log



\## Tools

Gemini: Used strictly under the "GenAI for language, tools for numbers" rule—helping with problem framing, Excel formula syntax, SQLite query debugging, and structured Markdown formatting. All calculations, cleaning, and final numbers were computed and verified by me in Microsoft Excel and SQLiteOnline.



\## Chat Logs



Block 1: Problem Framing and Excel Cleaning Formulas (Step 1)

Tool: Gemini

Stage: Step 1 (FRAMING.md and orders\_raw.csv cleaning in Microsoft Excel)

Workflow boundary: Safe for language (framing sub-questions and explaining Excel errors); Careful for data (writing Excel formulas for me to run—never computing totals or modifying data directly).

Prompt structure used (Role, Task, Context, Format, Constraint):

Role: Retail data quality analyst.

Task: Suggest clean Excel formulas to strip currency symbols, map city/status spellings, and fix Power Query Column1 headers and VLOOKUP errors.

Context: orders\_raw.csv (1,621 raw rows, columns order\_id, customer\_id, store\_code, city, order\_date, order\_value, status, delivery\_date, rating) in Microsoft Excel desktop.

Format: Plain numbered steps with exact formulas and no long essays.

Constraint: Reference only the 9 columns listed; do not calculate control totals or invent missing values.

Three checks run (Source, Sanity, Recompute): Ran every formula myself in Excel, checked every quarantined row against raw data (Source), confirmed 10.2% cancellation rate and INR 871.64 mean order value were realistic (Sanity), and recomputed all totals to match ops.db with 0 mismatches (Recompute: 1,587 clean + 13 quarantined + 21 duplicates = 1,621).



Block 2: SQL Query Review and Structured Fact Sheet (Steps 2 and 3)

Tool: Gemini

Stage: Steps 2 and 3 (sql/01\_periods.sql to sql/08\_extra\_facts.sql in SQLiteOnline and FACTS.md)

Workflow boundary: Careful for analysis (reviewing SQL syntax and NULL edge cases for me to execute in SQLiteOnline; database did all arithmetic).

Prompt structure used (Role, Task, Context, Format, Constraint):

Role: SQLite analytics reviewer.

Task: Check my SQL queries for the 20-order reliability cutoff and the NULL trap in NOT IN vs NOT EXISTS, then format my verified SQL outputs into a structured Fact Sheet.

Context: ops.db (stores, customers, orders tables) covering 1 August to 30 November 2026 across 9 AP-Telangana stores.

Format: Numbered Fact IDs (F01 to F27), an 8-point reconciliation list, and a 10-item Cannot-Answer list in plain text.

Constraint: Quote only numbers from my SQLiteOnline outputs; do not compute derived ratios or add causal explanations.

Three checks run (Source, Sanity, Recompute): Executed all 8 .sql files myself in SQLiteOnline, traced every Fact ID to its source query (Source), checked that Guntur Brodipet's 6 orders stayed unranked (Sanity), and verified all 8 reconciliation sums equalled 0 difference (Recompute).



Block 3: Assistant Guardrails, Audit, and Operations Memo (Steps 4 to 6)

Tool: Gemini

Stage: Steps 4 to 6 (instructions\_v1.md, instructions\_v2.md, TESTING.md, README.md, MEMO.md, DECISIONS.md)

Workflow boundary: Safe for language (structuring fixed four-field outputs, drafting plain-language refusal lines, and trimming MEMO.md under 400 words).

Prompt structure used (Role, Task, Context, Format, Constraint):

Role: Operations analytics documentation reviewer.

Task: Help structure the six-part assistant instructions, score the 17 MANUAL test replies against the Four Gates, and tighten MEMO.md for Sridevi Gadde.

Context: Verified FACTS.md (F01 to F27), test\_questions.csv, and transcript\_v0.md (R1 to R8).

Format: Fixed four-field assistant template (Answer, Evidence, Cannot tell, Human review) and 5 exact memo headings under 400 words.

Constraint: Zero causal words, zero invented or newly computed percentages, and flag human review for store comparisons, small groups, person blame, and push-backs.

Three checks run (Source, Sanity, Recompute): Verified every figure in MEMO.md and results.json against FACTS.md (Source), audited all R1 to R8 hallucinations in transcript\_v0.md (Sanity), and validated results.json syntax and MEMO.md word count (371 words, under 400) before publishing (Recompute).



\## One Specific Catch

Running my own Source and Recompute checks caught two real issues before submission: Guardrail 6 in instructions\_v1.md slipped in the causal word "because" (failing Gate 3 on Q6 and P1), and a typo in CLEANING.md listed 1,621 non-empty raw order\_value rows instead of 1,615 (6 were blank). I fixed both in instructions\_v2.md and CLEANING.md and re-verified every file before committing to GitHub.



