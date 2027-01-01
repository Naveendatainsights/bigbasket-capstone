# **AI\_LOG.md**





**## Tools**

**Gemini: Used as a step-by-step project assistant to check Excel cleaning formulas, verify SQLite queries run in SQLiteOnline, structure plain-text Markdown files, and cross-check reconciliation numbers.**



**## Chat Logs**



**Block 1: Data Cleaning and Framing (Step 1)**

**Tool: Gemini**

**Stage: Step 1 (Excel cleaning of orders\_raw.csv, CLEANING.md, FRAMING.md)**

**Used for: Checking Excel formulas for cleaning order\_value, rating, and city mapping, verifying control totals against ops.db, and structuring CLEANING.md and FRAMING.md.**

**Key prompts: Asked for step-by-step Excel formula help when Power Query added Column1 headers, VLOOKUP repeated Hyderabad, and a duplicate order\_value\_clean column caused #REF! errors on the checks tab.**

**What I gave: Screenshots of my Excel workbook tabs, the capstone working guide, and orders\_raw.csv.**

**Corrections made: Removed the extra Power Query header row, fixed the VLOOKUP range across K2:K1601, deleted the duplicate column in the clean tab, and verified all control totals (1,587 clean orders, 1425 delivered, 162 cancelled, 10.2% rate, INR 1,249,809 delivered revenue) with zero mismatches.**



**Block 2: SQL Verification and Fact Sheet (Steps 2 and 3)**

**Tool: Gemini**

**Stage: Step 2 (sql/01\_periods.sql to sql/08\_extra\_facts.sql in SQLiteOnline) and Step 3 (FACTS.md)**

**Used for: Reviewing the 8 SQLite queries, checking file extensions in Windows File Explorer, and drafting FACTS.md in plain, readable language without Markdown table clutter.**

**Key prompts: Asked how to fix .sql.txt extensions in File Explorer and asked to draft FACTS.md with 27 verified facts, a reconciliation check, and a cannot-answer list in a plain, humanized format.**

**What I gave: Screenshots of my sql/ folder and test\_questions.csv, plus my verified SQL outputs from SQLiteOnline.**

**Corrections made: Turned on File name extensions in Windows File Explorer to rename .sql.txt files properly to .sql, and formatted F21 as 40.50 to match the two-decimal rounding rule where SQLite prints 40.5.**



**Block 3: Assistant Spec, Testing, Audit, and Final Docs (Steps 4 to 6)**

**Tool: Gemini**

**Stage: Steps 4, 5, and 6 (instructions\_v1.md, README.md, transcripts\_v1.md, TESTING.md, instructions\_v2.md, transcripts\_v2.md, MEMO.md, DECISIONS.md, results.json)**

**Used for: Structuring the six-part assistant instructions, scoring the 17 MANUAL test prompts against the Four Gates, auditing R1 to R8 from transcript\_v0.md, and keeping MEMO.md within the 400-word body limit.**

**Key prompts: Selected the offline MANUAL testing path and asked for complete plain-text drafts with no pipe tables, bullet dashes, or bold markers.**

**What I gave: Starter test\_questions.csv and transcript\_v0.md along with my saved FACTS.md and step-by-step confirmations.**

**Corrections made: Caught and removed the causal word "because" from Guardrail 6 in instructions\_v2.md, tightened the no-computed-numbers rule after Q13 calculated 68.0% in v1, and added a multi-store clarifying-question check for Q14.**



**## One Specific Catch**

**In Step 5, I caught that Guardrail 6 in instructions\_v1.md still contained the causal word "because" ("I cannot predict future months because the fact sheet ends on 30 November 2026"), which failed Gate 3 on Q6 and P1. I fixed it in instructions\_v2.md by changing the line to "I cannot predict future months; the fact sheet ends on 30 November 2026." and re-tested both prompts to pass all four gates.**



