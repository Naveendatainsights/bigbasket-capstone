# **MEMO.md**





\# Operations Memo: BigBasket AP-Telangana Cancellation Assistant



To: Sridevi Gadde, Head of Operations

From: Operations Analytics

Date: 1 January 2027



\## Decision



Your team can use this assistant to look up verified August to November 2026 cancellation figures by cluster, store, and sign-up channel with Fact IDs. Do not use it to explain root causes, predict December numbers, rank low-volume stores, or judge individual store managers.



\## What the data supports



Cluster cancellations rose by 7.7 percentage points from 5.9% in Period 1 (Aug-Sep 2026) to 13.6% in Period 2 (Oct-Nov 2026). Almost all of that jump sits in Dark Store orders placed by website sign-up customers, which rose from 5.6% (8/143) to 47.6% (80/168) and lost INR 67,504 out of the INR 99,236 total Period 2 value lost. Outside dark-store website orders, Period 2 cancellations stayed flat at 5.7% (41/719), and app sign-up cancellations actually dipped from 6.6% to 6.2%. All four reliable stores above the 13.6% cluster rate are Dark Stores. At Vijayawada Central, the 28.0% Period 2 rate breaks down into 50.0% on its 62 website orders versus 6.3% on its 63 other orders.



\## What it cannot tell



First, the data has no cancellation reason column, no checkout or payment error log, and no dispatch timestamp, and 0 of the 162 cancelled orders have a delivery date. It cannot show why dark-store website orders cancelled or whether delivery speed played any part. Second, records end on 30 November 2026 and cover only the 9 AP-Telangana stores, leaving December results, full-year 2026 numbers, and other clusters outside our view.



\## Trust and review



The assistant quotes only verified numbers from FACTS.md with Fact IDs and refuses forecasts, causal questions, derived calculations, small-group rankings, and manager blame using fixed wording. An Operations Analyst must review and approve any reply involving store-level comparisons, below-threshold stores (Guntur Brodipet, Warangal Hanamkonda), individual managers, or user push-back before the team acts on it.



\## Next check



Before taking action on any store or manager, pull website checkout, payment gateway, and dark-store inventory and dispatch logs for 1 October to 30 November 2026 to investigate why dark-store website orders cancelled at 47.6% while retail-outlet website orders (5.6%) and dark-store app orders (7.0%) did not.



\## Short Answers



1\. Which fact-sheet number do you trust least, and why?

I trust Guntur Brodipet's 50.0% raw Period 2 cancellation rate (F09) least. It is based on only 6 orders (3 cancelled) after the store opened on 26 October 2026, well below the 20-order reliability cutoff. One extra order shifts that percentage by more than 7 points, so treating it as a stable store metric would mislead the team.



2\. What would rules without gates have got wrong in your tests?

In our audit of transcript\_v0.md, unguarded replies quoted a wrong rate (35% instead of 31.3% in R2), invented 30-minute delivery delays (R7), added a causal claim (R1), calculated an unverified 68% share and dropped the Human review field (R4), blamed Vijayawada Central's manager (R6), and ranked 6-order Guntur Brodipet as highest (R3, R8). Even in v1, Gates 1 and 3 caught a causal word in a refusal, an on-the-fly percentage, and an unverified store guess.



3\. What would you add to the fact sheet?

I would add three verified facts from fresh operational logs: first, a breakdown of Period 2 dark-store website cancellations by cancellation reason and initiator (customer vs. system or store); second, Period 2 website versus non-website order counts and cancellation rates for all four reliable Dark Stores, not only Vijayawada Central; and third, Period 2 city-level cancellation rates so city-level questions like Q14 can be answered directly.



