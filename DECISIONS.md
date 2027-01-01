# **DECISIONS.md**



\# Assumptions and Design Decisions



\## Assumptions and Decisions



1\. Duplicate removal rule (orders\_raw.csv): When an order\_id appears more than once, we keep the first row and remove the duplicate. All 21 duplicate rows in orders\_raw.csv are exact copies of existing clean orders, so keeping the first row matches ops.db with 0 mismatches.

2\. Order value bounds and quarantine: Any row with a blank, negative (below 0), or above 100,000 order\_value after removing the rupee symbol and commas is moved to the Quarantine table instead of deleted. The valid high-value order of INR 52,400 on 2026-10-17 is within the 100,000 limit and stays in clean orders, matching ops.db.

3\. Unregistered buyers (blank customer\_id): The 54 clean orders with blank customer\_id are real orders kept in period and store totals. They are labelled "unregistered" in 03\_by\_channel.sql and 04\_store\_type\_channel.sql and are never ranked as a marketing sign-up channel.

4\. Reliable group rule for 08\_extra\_facts.sql (website orders per dark store): Calculated as the mean of Period 1 and Period 2 website orders across the 4 reliable Dark Stores (Banjara Hills Hub, Gachibowli Hub, Vijayawada Central, and Visakhapatnam MVP Colony) that met the 20-order threshold, excluding Guntur Brodipet (6 orders in Period 2).

5\. High-spender average rule (07\_high\_spenders.sql): Average delivered spend is calculated over the 365 registered customers (customer\_id not null) who have at least one delivered order, giving INR 3,149.15 and 159 customers above average.

6\. Offline MANUAL testing path: All 17 test prompts (Q1 to Q12, P1 to P3, and custom probes Q13 and Q14) were tested under the offline MANUAL path in assistant/transcripts\_v1.md and assistant/transcripts\_v2.md, paired with a full sentence-by-sentence audit of R1 to R8 from transcript\_v0.md in TESTING.md.



\## Two Personal Design Choices



\### Choice 1: Exact Wording of Each Refusal

Choice made: Short, fixed, neutral refusal sentences (one exact sentence per guardrail trigger in README.md and instructions\_v2.md) that name the exact data boundary (such as "1 August to 30 November 2026", "fewer than 20 orders in the period", or "no manager performance or dispatch data") without using causal words, followed by verified nearby facts where helpful.

Option turned down: Letting the assistant write free-form conversational refusals on its own, or replying with a bare "I cannot answer that" with no explanation.

Why: Free-form wording drifts when users push back (as in P1 to P3) and can slip in causal words or guesses, while bare refusals frustrate operations staff without showing what data is missing. Fixed boundary-naming sentences are easy to check at Gate 3 and tell the team clearly what extra data is needed.



\### Choice 2: When a Reply Needs Human Review

Choice made: Require Operations Analyst sign-off ("Human review: Required (Operations Analyst)") on four specific triggers: questions about blaming or evaluating a person (Q8, P2), questions about below-threshold stores (Q11, Q12, P3), store-level performance comparisons (Q3), and any follow-up push-back pressuring a guardrail (P1 to P3). Routine descriptive lookups (Q1, Q2, Q4) and clean out-of-scope refusals (Q5, Q6, Q7, Q9, Q10, Q13, Q14) are marked Not required.

Option turned down: Requiring human review on every single reply (100% review) OR requiring review only when the assistant refuses a question.

Why: Reviewing every routine lookup slows the team down and defeats the purpose of a quick fact assistant, while reviewing only refusals would miss store-level comparisons like Q3 where an accurate number can still be misread as manager blame. Targeting Operations Analyst review to person, store-comparison, small-group, and push-back queries puts human oversight where operational risk is highest.



