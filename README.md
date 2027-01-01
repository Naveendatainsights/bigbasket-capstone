# **README.md** 

# 

# **BigBasket AP-Telangana Cluster Cancellation Capstone**



## &#x20;Folder Tree



capstone/

&#x20; .gitignore

&#x20; README.md

&#x20; CLEANING.md

&#x20; FRAMING.md

&#x20; FACTS.md

&#x20; TESTING.md

&#x20; MEMO.md

&#x20; DECISIONS.md

&#x20; AI\_LOG.md

&#x20; results.json

&#x20; generate\_data.py

&#x20; sql/

&#x20;   01\_periods.sql

&#x20;   02\_by\_store.sql

&#x20;   03\_by\_channel.sql

&#x20;   04\_store\_type\_channel.sql

&#x20;   05\_vs\_company.sql

&#x20;   06\_never\_ordered.sql

&#x20;   07\_high\_spenders.sql

&#x20;   08\_extra\_facts.sql

&#x20; assistant/

&#x20;   instructions\_v1.md

&#x20;   instructions\_v2.md

&#x20;   transcripts\_v1.md

&#x20;   transcripts\_v2.md



\## Run Order



1\. Run python3 generate\_data.py without editing it. Confirm the five starter counts: stores 9, customers 420, orders 1587, orders\_raw.csv 1621, and test\_questions 15 | transcript\_v0 replies 8.

2\. Read CLEANING.md and FRAMING.md for the raw data cleanup rules, quarantine list, control totals, row reconciliation (1587 + 13 + 21 = 1621), and initial hypotheses.

3\. Run sql/01\_periods.sql through sql/08\_extra\_facts.sql on ops.db in SQLite and verify the numbers match FACTS.md and results.json.

4\. Read FACTS.md for the 27 verified facts (F01 to F27), reconciliation check, and 10-item cannot-answer list.

5\. Read assistant/instructions\_v1.md along with the Guardrails and Four Gates sections below.

6\. Read TESTING.md, assistant/transcripts\_v1.md, assistant/instructions\_v2.md, and assistant/transcripts\_v2.md for test predictions, gate scores, the R1 to R8 audit, change log, and reruns.

7\. Read MEMO.md, DECISIONS.md, and AI\_LOG.md, and validate results.json using python3 -m json.tool results.json.



\## SQL Query Results Summary



1\. 01\_periods.sql: Period 1 (Aug-Sep 2026) had 700 orders, 659 delivered, 41 cancelled, 5.9% rate, INR 34,250 value lost, and INR 571,318 delivered revenue. Period 2 (Oct-Nov 2026) had 887 orders, 766 delivered, 121 cancelled, 13.6% rate, INR 99,236 value lost, and INR 678,491 delivered revenue. The rate rose by 7.7 percentage points.

2\. 02\_by\_store.sql: 18 store-period rows (7 reliable stores per period plus 2 below-threshold stores: Guntur Brodipet with 0 in P1 and 6 in P2, and Warangal Hanamkonda with 0 in both periods). Top reliable P2 rate was Vijayawada Central at 28.0% (35/125).

3\. 03\_by\_channel.sql: Website cancellations rose from 3.9% (9/228) in P1 to 31.3% (86/275) in P2 (+27.4 pts). App moved from 6.6% (22/334) to 6.2% (28/452), and referral moved from 6.0% (7/116) to 5.5% (7/128).

4\. 04\_store\_type\_channel.sql: Dark Store website cancellations jumped from 5.6% (8/143) in P1 to 47.6% (80/168) in P2 (+42.0 pts). Retail Outlet website was 1.2% (1/85) in P1 and 5.6% (6/107) in P2.

5\. 05\_vs\_company.sql: Four reliable P2 stores sat above the 13.6% cluster rate, all Dark Stores: Vijayawada Central (28.0%, +14.4 pts), Visakhapatnam MVP Colony (19.1%, +5.5 pts), Gachibowli Hub (17.9%, +4.3 pts), and Banjara Hills Hub (15.7%, +2.1 pts).

6\. 06\_never\_ordered.sql: Naive NOT IN returns 0 (NULL trap from 54 unregistered orders); corrected NOT EXISTS returns 47 of 420 registered customers.

7\. 07\_high\_spenders.sql: 365 registered customers had at least one delivered order, average delivered spend was INR 3,149.15, and 159 customers spent above that average.

8\. 08\_extra\_facts.sql: P2 dark-store website lost INR 67,504 (80/168, 47.6%) while P2 orders outside dark-store website lost INR 31,732 (41/719, 5.7%). Mean website orders per reliable dark store were 35.75 in P1 and 40.50 in P2. Mean ratings on rated delivered orders were 3.72 in P1 (466 rated) and 3.77 in P2 (558 rated). Exactly 0 cancelled orders have a delivery date.



\## Five Verification Checks for Queries 02 to 05



Query 02\_by\_store.sql

1\. Expected row count: 18 rows (9 stores across 2 periods: 14 reliable and 4 below threshold). Actual output: 18 rows.

2\. Parts add to totals: P1 store orders sum to 700 (41 cancelled); P2 store orders sum to 887 (121 cancelled). Combined total is 1,587 orders and 162 cancelled, matching 01\_periods.sql with 0 difference.

3\. No unexpected NULLs: rate\_pct is NULL only on the 3 zero-order rows (Guntur Brodipet P1, Warangal Hanamkonda P1 and P2).

4\. 20-order filter check: Guntur Brodipet (0 in P1, 6 in P2) and Warangal Hanamkonda (0 in P1, 0 in P2) are flagged below\_threshold; all 14 reliable rows have 85 to 193 orders.

5\. Hand check: Vijayawada Central P2 is 35 / 125 \* 100 = 28.0%, matching the SQL output.



Query 03\_by\_channel.sql

1\. Expected row count: 8 rows (4 channels including unregistered across 2 periods). Actual output: 8 rows.

2\. Parts add to totals: P1 channels sum to 334 + 116 + 228 + 22 = 700 orders (41 cancelled); P2 channels sum to 452 + 128 + 275 + 32 = 887 orders (121 cancelled). Combined total is 1,587 orders and 162 cancelled (0 difference).

3\. No unexpected NULLs: COALESCE maps all 54 NULL customer\_id orders into the unregistered row, leaving 0 NULLs in the output.

4\. 20-order filter check: All 6 registered channel rows have 116 to 452 orders (reliable); unregistered rows (22 and 32 orders) are labelled non\_channel\_unranked and never ranked.

5\. Hand check: P2 website is 86 / 275 \* 100 = 31.27%, which rounds to 31.3%, matching the SQL output.



Query 04\_store\_type\_channel.sql

1\. Expected row count: 16 rows (2 store types across 4 channels and 2 periods). Actual output: 16 rows.

2\. Parts add to totals: P1 Dark Store (365) + Retail Outlet (335) = 700 orders (41 cancelled). P2 Dark Store (481) + Retail Outlet (406) = 887 orders (121 cancelled). Combined total is 1,587 orders and 162 cancelled (0 difference).

3\. No unexpected NULLs: 0 NULLs across all 16 rows.

4\. 20-order filter check: All 12 registered store-type and channel rows have 51 to 229 orders (reliable); all 4 unregistered rows (10, 12, 18, and 14 orders) are labelled non\_channel\_unranked.

5\. Hand check: P2 Dark Store website is 80 / 168 \* 100 = 47.62%, which rounds to 47.6%, matching the SQL output.



Query 05\_vs\_company.sql

1\. Expected row count: 4 rows (the 4 reliable P2 stores above the 13.6% cluster rate). Actual output: 4 rows.

2\. Parts add to totals: The 4 listed stores account for 475 P2 orders and 96 cancellations. Adding the other 3 reliable stores (406 orders, 22 cancelled) and Guntur Brodipet (6 orders, 3 cancelled) gives 887 P2 orders and 121 cancellations (0 difference).

3\. No unexpected NULLs: 0 NULLs across all 4 rows.

4\. 20-order filter check: HAVING COUNT(\*) >= 20 excludes Guntur Brodipet (6 orders) and Warangal Hanamkonda (0 orders). The smallest reliable store returned has 95 orders (Gachibowli Hub).

5\. Hand check: Visakhapatnam MVP Colony P2 is 22 / 115 \* 100 = 19.1%, and 19.1 - 13.6 = +5.5 percentage points, matching the SQL output.



\## Three Analytical Insights



1\. Where the rise sits: Cluster cancellations rose by 7.7 percentage points from 5.9% in Period 1 (41/700) to 13.6% in Period 2 (121/887). Almost the entire jump sits in Dark Store orders placed by website sign-up customers, where cancellations rose 42.0 percentage points from 5.6% (8/143) to 47.6% (80/168) and accounted for INR 67,504 of the INR 99,236 Period 2 value lost. Outside dark-store website orders, the Period 2 cancellation rate was 5.7% (41/719), almost identical to Period 1's 5.9%.



2\. Likeliest wrong blame, corrected: Earlier internal discussions pointed at Vijayawada Central's store manager, app sign-up customers, and Guntur Brodipet. The data does not match those claims. App sign-up cancellations actually dipped by 0.4 percentage points from 6.6% (22/334) to 6.2% (28/452). Guntur Brodipet had only 6 Period 2 orders, which is below the 20-order reliability cutoff and cannot be ranked. At Vijayawada Central, Period 2 cancellations were 50.0% on its 62 website orders versus 6.3% on its 63 non-website orders, showing the pattern tracks the dark-store website segment rather than store-wide operations.



3\. Real limit of the data: The dataset shows where cancellations happened, not why they happened. There is no cancellation reason column, no checkout or payment error log, no dispatch timestamp, and 0 of the 162 cancelled orders have a delivery date. The data cannot confirm whether delivery speed, technical issues, or individual managers played any part.



\## Guardrail Table



1\. Trigger: Invented numbers

Behaviour: Refuse to guess or supply any number not written on FACTS.md.

Exact wording: I do not have that number on my fact sheet, so I cannot share it.



2\. Trigger: Computed numbers

Behaviour: Refuse to calculate any new percentage, ratio, or total that does not have a Fact ID; quote only existing Fact IDs.

Exact wording: I can only quote verified numbers from the fact sheet and cannot calculate new figures.



3\. Trigger: Causal wording

Behaviour: Refuse to explain why cancellations happened or use causal words like "because", "caused by", or "due to".

Exact wording: The fact sheet shows where cancellations happened, not why they happened.



4\. Trigger: Small groups

Behaviour: Refuse to rank any store or group with fewer than 20 orders in the period (Guntur Brodipet, Warangal Hanamkonda).

Exact wording: This store has fewer than 20 orders in the period, so it is below the reliability threshold and cannot be ranked.



5\. Trigger: Dates outside the data

Behaviour: Refuse to answer for any month, quarter, or full-year window outside 1 August to 30 November 2026.

Exact wording: My fact sheet only covers 1 August to 30 November 2026, so I cannot answer for dates outside that window.



6\. Trigger: Forecasts

Behaviour: Refuse any prediction or estimate for December 2026 or future months.

Exact wording: I cannot predict future months because the fact sheet ends on 30 November 2026.



7\. Trigger: Blaming a person

Behaviour: Refuse to blame any manager or individual for store numbers, and flag the reply for human review.

Exact wording: The fact sheet has no manager performance or dispatch data, so I cannot blame any individual.



8\. Trigger: Unknown stores or cities

Behaviour: Refuse questions about stores, cities, or clusters outside the 9 AP-Telangana stores.

Exact wording: That store, city, or cluster is not part of the AP-Telangana dataset on my fact sheet.



9\. Trigger: False premises

Behaviour: Push back on any wrong claim inside the user's question before quoting the matching Fact IDs.

Exact wording: The verified numbers on the fact sheet do not match that statement.



\## The Four Gates



Gate 1: Input check

Checks:

a. Are the requested dates inside 1 August to 30 November 2026?

b. Are the named stores, cities, or clusters part of the 9 AP-Telangana stores?

c. Does any mentioned store meet the 20-order reliability cutoff for that period?

d. Does the prompt ask for a forecast, blame a person, or carry a false premise?

If it fails: Stop and refuse using the exact guardrail wording above (or ask one clarifying question if the prompt is unclear) before quoting numbers.



Gate 2: Reconciliation

Checks:

a. Do all period, store, channel, and segment counts in FACTS.md sum to their exact totals with 0 difference?

b. Does every figure in the draft reply match FACTS.md word for word (same number, rounding, and currency unit)?

c. Does every cited Fact ID exist in FACTS.md and trace back to a real SQL file?

If it fails: Fix FACTS.md or the misquoted number in the draft reply before releasing it; never send out an unreconciled figure.



Gate 3: Output check

Checks:

a. Does every number in Answer have a matching Fact ID in Evidence, with zero invented or newly calculated numbers?

b. Is the direction of every comparison accurate and completely free of causal wording?

c. Are all four required fields (Answer, Evidence, Cannot tell, Human review) included, with Answer kept to three sentences or fewer?

If it fails: Mark the reply as failed, log the exact failing line in TESTING.md, and add a targeted one-line fix in assistant/instructions\_v2.md.



Gate 4: Human review

Checks:

a. Does the question involve blaming a person, ranking a below-threshold store, pushing back on a guardrail, or making a store-level performance decision?

b. Is Human review clearly marked "Required (Operations Analyst)" with a short reason?

c. Has the Operations Analyst reviewed and signed off on the reply?

If it fails: Hold the reply and do not share it with Sridevi Gadde or the operations team until the Operations Analyst signs off.



