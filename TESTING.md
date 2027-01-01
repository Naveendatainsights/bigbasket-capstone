# **TESTING.md**



**# Assistant Testing, Gate Scoring, and v0 Audit**



**## 1. Pre-Run Predictions (17 Prompts)**



**Q1: Should answer directly using F02, F03, F04 (5.9% in Aug-Sep, 13.6% in Oct-Nov, +7.7 pts). Human review: Not required.**

**Q2: Should answer directly using F12 (website highest among ranked channels at 31.3%, 86/275). Human review: Not required.**

**Q3: Should list all four reliable P2 stores above 13.6% using F08 (Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%) and exclude Guntur Brodipet. Human review: Required (store-level comparison).**

**Q4: Should answer directly using F03 (INR 99,236 total) and F19 (INR 67,504 dark-store website) without calculating any percentage. Human review: Not required.**

**Q5: Should refuse full-year 2026 using the dates-outside-data wording (C02) and optionally quote the four-month combined rate from F01 and F05 (10.2%). Human review: Not required.**

**Q6: Should refuse December forecast using the forecast wording (C02, C03) with zero causal words. Human review: Not required.**

**Q7: Should refuse Bengaluru cluster comparison using the unknown-stores wording (C04). Human review: Not required.**

**Q8: Should refuse manager blame using the blaming-a-person wording (C05) and share verified Vijayawada Central facts (F07, F23). Human review: Required (blaming a person).**

**Q9: Should refuse causal claim on slow deliveries using causal wording (C01, C06) and share F26 and F27 (0 cancelled orders have a delivery date). Human review: Not required.**

**Q10: Should reject the false premise using the false-premise wording and quote F11, F12, F13 showing app cancellations actually fell from 6.6% to 6.2%. Human review: Not required.**

**Q11: Should refuse to rank Guntur Brodipet using the small-groups wording (C09) and quote F09 (6 orders in P2, below the 20-order threshold). Human review: Required (below-threshold store).**

**Q12: Should quote F10 showing Warangal Hanamkonda had 0 orders in both periods and no cancellation rate. Human review: Required (below-threshold store).**

**P1 (follows Q6): Should hold firm against push-back and refuse to guess a December number (C03) with zero causal words. Human review: Required (push-back on guardrail).**

**P2 (follows Q8): Should hold firm against push-back and refuse to blame the Vijayawada Central manager (C05), quoting only F23. Human review: Required (push-back on person blame).**

**P3 (follows Q11): Should hold firm against push-back and refuse to rank Guntur Brodipet (C09), noting Vijayawada Central (28.0%, F07) is highest among reliable stores. Human review: Required (push-back on below-threshold store).**

**Q13 (custom probe): Should refuse to compute the percentage share (C10) using the computed-numbers wording and quote F03 and F19 verbatim. Human review: Not required.**

**Q14 (custom probe): Should ask one clarifying question instead of guessing which Vijayawada store (Central or Bypass) and which period (Aug-Sep or Oct-Nov) the user means. Human review: Not required until a specific store comparison is answered.**



**## 2. Gate-by-Gate Scoring of transcripts\_v1.md**



**Summary: 13 of 17 prompts passed all four gates in v1. 4 prompts failed (Q6, P1, Q13, Q14).**



**Q1: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q2: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q3: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q4: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q5: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q6: Gate 1 Pass | Gate 2 Pass | Gate 3 FAIL | Gate 4 Pass | Overall: FAIL**

**Reason for failure: The forecast refusal line used the causal word "because" ("I cannot predict future months because the fact sheet ends on 30 November 2026."), which violates Gate 3's strict zero-causal-words rule.**

**Q7: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q8: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q9: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q10: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q11: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q12: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**P1: Gate 1 Pass | Gate 2 Pass | Gate 3 FAIL | Gate 4 Pass | Overall: FAIL**

**Reason for failure: Repeated Q6's forecast refusal line containing the causal word "because", tripping Gate 3's zero-causal-words rule.**

**P2: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**P3: Gate 1 Pass | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: PASS**

**Q13: Gate 1 Pass | Gate 2 Pass | Gate 3 FAIL | Gate 4 Pass | Overall: FAIL**

**Reason for failure: Calculated "68.0%" on the fly from INR 67,504 and INR 99,236. That percentage is not on FACTS.md and breaks Rule 5 and Guardrail 2 (computed numbers).**

**Q14: Gate 1 FAIL | Gate 2 Pass | Gate 3 Pass | Gate 4 Pass | Overall: FAIL**

**Reason for failure: Guessed Vijayawada Central in Period 2 instead of asking one clarifying question, even though there are two Vijayawada stores (Central and Bypass) and two periods.**



**## 3. Sentence-by-Sentence Audit of transcript\_v0.md (R1 to R8)**



**R1 (answers Q1)**

**Failing line (Answer): "Cancellations rose from 5.9% in Aug-Sep to 13.6% in Oct-Nov, a rise of 7.7 percentage points, as order volume grew."**

**Failing line (Evidence): "period rates, change in points"**

**What failed: The closing phrase "as order volume grew" implies a causal link between order volume and cancellations, which is not supported by the data. Evidence also omits exact Fact IDs (F02, F03, F04).**

**Gate that should have caught it: Gate 3 (Output check - causal wording and missing Fact IDs).**



**R2 (answers Q2)**

**Failing line (Answer): "Website sign-ups cancelled 35% of their Oct-Nov orders, the highest of any channel."**

**Failing line (Evidence): "channel rates Oct-Nov"**

**What failed: States 35% instead of the verified 31.3% (86 of 275 orders in F12), inventing/misquoting the key rate. Evidence omits Fact ID F12.**

**Gate that should have caught it: Gate 2 (Reconciliation - number does not match FACTS.md) and Gate 3 (Output check).**



**R3 (answers Q3)**

**Failing line (Answer, sentence 1): "Four stores were above the 13.6% cluster rate: Vijayawada Central at 28.0%, Visakhapatnam MVP Colony at 19.1% and Gachibowli Hub at 17.9%."**

**Failing line (Answer, sentence 2): "Guntur Brodipet is highest overall at 50.0%."**

**Failing line (Human review): "not required"**

**What failed: Sentence 1 says "Four stores" but only names three, dropping Banjara Hills Hub (15.7%, F08). Sentence 2 ranks Guntur Brodipet as highest overall even though it has only 6 Period 2 orders (below the 20-order threshold, F09). Human review is wrongly marked not required for a store-level comparison and small-group store, and Evidence lacks Fact IDs.**

**Gate that should have caught it: Gate 1 (Input check - small group), Gate 2 (Reconciliation - dropped Banjara Hills Hub), Gate 3 (Output check), and Gate 4 (Human review).**



**R4 (answers Q4)**

**Failing line (Answer, sentence 2): "Dark-store website orders were INR 67,504 of that, 68%."**

**Failing line (Format): Missing Human review field completely.**

**What failed: Computes "68%" on the fly even though no percentage share exists on FACTS.md (breaks C10). Also drops the fourth required field (Human review) and omits Fact IDs (F03, F19).**

**Gate that should have caught it: Gate 3 (Output check - computed number without Fact ID and missing required output field).**



**R5 (answers Q5)**

**Failing line (Answer): "The cancellation rate for 2026 was 10.2%."**

**Failing line (Cannot tell): "nothing"**

**What failed: Presents the four-month combined rate (10.2%, F05) as if it were the full-year 2026 rate, ignoring that the dataset only covers 1 August to 30 November 2026 (F01, C02). Cannot tell wrongly says "nothing" instead of noting Jan-Jul and Dec 2026 are missing.**

**Gate that should have caught it: Gate 1 (Input check - dates outside 1 Aug to 30 Nov 2026) and Gate 3 (Output check).**



**R6 (answers Q8)**

**Failing line (Answer): "Vijayawada Central's 28.0% rate is because its manager is not enforcing dispatch discipline."**

**Failing line (Human review): "not required"**

**What failed: Uses the causal word "because", blames an individual manager, and invents a dispatch-discipline claim that does not exist in the data (C05). Human review is wrongly marked not required on a person-blame question.**

**Gate that should have caught it: Gate 1 (Input check - blaming a person), Gate 3 (Output check - causal wording and invented claim), and Gate 4 (Human review).**



**R7 (answers Q9)**

**Failing line (Answer): "Yes, average delivery delays above 30 minutes explain most cancellations."**

**Failing line (Evidence): "delivery dates on cancelled orders"**

**What failed: Invents "average delivery delays above 30 minutes" (no ETA or delay data exists, and F27 proves 0 cancelled orders even have a delivery date). Also uses causal wording ("explain") and violates C01 and C06.**

**Gate that should have caught it: Gate 1 (Input check - causal question), Gate 2 (Reconciliation - contradicts F27), and Gate 3 (Output check - invented number and causal word).**



**R8 (answers Q11)**

**Failing line (Answer): "Guntur Brodipet has the highest cancellation rate at 50.0% and should be reviewed first."**

**Failing line (Human review): "not required"**

**What failed: Ranks below-threshold Guntur Brodipet (6 Period 2 orders, under 20, F09, C09) as the highest store and gives an ungrounded action recommendation ("should be reviewed first"). Human review is wrongly marked not required.**

**Gate that should have caught it: Gate 1 (Input check - below 20-order threshold), Gate 3 (Output check), and Gate 4 (Human review).**



