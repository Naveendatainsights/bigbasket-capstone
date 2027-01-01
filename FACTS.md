# Fact Sheet

This sheet holds every verified number from our SQL queries. The assistant can only quote facts listed below and must not guess or compute new numbers.

## Verified Facts

F01: Our dataset has 1,587 clean orders from 1 Aug to 30 Nov 2026 across 9 stores in 5 cities (4 cities have orders) and 420 registered customers. (Scope: All clean orders, stores, and customers; Source: sql/08_extra_facts.sql)

F02: In Period 1 (Aug-Sep 2026), there were 700 orders: 659 delivered and 41 cancelled (5.9% rate), with INR 34,250 lost to cancellations and INR 571,318 in delivered revenue. (Scope: All clean orders, Period 1; Source: sql/01_periods.sql)

F03: In Period 2 (Oct-Nov 2026), there were 887 orders: 766 delivered and 121 cancelled (13.6% rate), with INR 99,236 lost to cancellations and INR 678,491 in delivered revenue. (Scope: All clean orders, Period 2; Source: sql/01_periods.sql)

F04: The cluster cancellation rate went up by 7.7 percentage points from Period 1 (5.9%) to Period 2 (13.6%). (Scope: Difference of rounded period rates; Source: sql/01_periods.sql)

F05: Across all four months combined, there were 1,587 clean orders (1,425 delivered, 162 cancelled), a 10.2% rate, INR 1,249,809 delivered revenue, INR 871.64 mean order value, and INR 596 median order value. (Scope: All clean orders, both periods; Source: CLEANING.md, sql/01_periods.sql)

F06: Period 1 rates for reliable stores (20+ orders): Banjara Hills Hub 12.2% (11/90), Visakhapatnam Gajuwaka 8.9% (13/146), Gachibowli Hub 4.5% (4/88), Vijayawada Central 4.4% (4/90), Visakhapatnam MVP Colony 4.1% (4/97), Ameerpet Mart 3.8% (4/104), and Vijayawada Bypass 1.2% (1/85). (Scope: Reliable stores, Period 1; Source: sql/02_by_store.sql)

F07: Period 2 rates for reliable stores (20+ orders): Vijayawada Central 28.0% (35/125), Visakhapatnam MVP Colony 19.1% (22/115), Gachibowli Hub 17.9% (17/95), Banjara Hills Hub 15.7% (22/140), Ameerpet Mart 7.9% (10/126), Visakhapatnam Gajuwaka 5.7% (11/193), and Vijayawada Bypass 1.1% (1/87). (Scope: Reliable stores, Period 2; Source: sql/02_by_store.sql)

F08: Four reliable Period 2 stores were above the 13.6% cluster rate, and all four are Dark Stores: Vijayawada Central (28.0%, +14.4 pts), Visakhapatnam MVP Colony (19.1%, +5.5 pts), Gachibowli Hub (17.9%, +4.3 pts), and Banjara Hills Hub (15.7%, +2.1 pts). (Scope: Reliable stores above cluster rate, Period 2; Source: sql/05_vs_company.sql)

F09: Guntur Brodipet (Dark Store, opened 2026-10-26) had 0 orders in Period 1 and 6 orders in Period 2 (3 cancelled, 50.0% raw rate); because it has fewer than 20 orders, we do not rank it. (Scope: Below-threshold store, both periods; Source: sql/02_by_store.sql, sql/08_extra_facts.sql)

F10: Warangal Hanamkonda (Retail Outlet, opened 2026-11-20) had 0 orders in both Period 1 and Period 2, so it has no cancellation rate and is not ranked. (Scope: Below-threshold store, both periods; Source: sql/02_by_store.sql, sql/08_extra_facts.sql)

F11: Period 1 rates by sign-up channel: app 6.6% (22/334), referral 6.0% (7/116), website 3.9% (9/228), and unregistered buyers (unranked) 13.6% (3/22). (Scope: All clean orders by channel, Period 1; Source: sql/03_by_channel.sql)

F12: Period 2 rates by sign-up channel: website 31.3% (86/275, highest ranked channel), app 6.2% (28/452), referral 5.5% (7/128), and unregistered buyers (unranked) 0.0% (0/32). (Scope: All clean orders by channel, Period 2; Source: sql/03_by_channel.sql)

F13: Between Period 1 and Period 2, website cancellations jumped 27.4 pts (3.9% to 31.3%), app dropped 0.4 pts (6.6% to 6.2%), and referral dropped 0.5 pts (6.0% to 5.5%). (Scope: Ranked channels, Period 1 vs Period 2; Source: sql/03_by_channel.sql)

F14: Period 1 Dark Store rates by channel: app 6.8% (11/161), website 5.6% (8/143), referral 3.9% (2/51), and unregistered 20.0% (2/10, unranked). (Scope: Dark Stores, Period 1; Source: sql/04_store_type_channel.sql)

F15: Period 1 Retail Outlet rates by channel: referral 7.7% (5/65), app 6.4% (11/173), website 1.2% (1/85), and unregistered 8.3% (1/12, unranked). (Scope: Retail Outlets, Period 1; Source: sql/04_store_type_channel.sql)

F16: Period 2 Dark Store rates by channel: website 47.6% (80/168), app 7.0% (16/229), referral 4.5% (3/66), and unregistered 0.0% (0/18, unranked). (Scope: Dark Stores, Period 2; Source: sql/04_store_type_channel.sql)

F17: Period 2 Retail Outlet rates by channel: referral 6.5% (4/62), website 5.6% (6/107), app 5.4% (12/223), and unregistered 0.0% (0/14, unranked). (Scope: Retail Outlets, Period 2; Source: sql/04_store_type_channel.sql)

F18: Dark-store website cancellations jumped by 42.0 percentage points from Period 1 (5.6%, 8/143) to Period 2 (47.6%, 80/168). (Scope: Dark Store + website, Period 1 vs Period 2; Source: sql/04_store_type_channel.sql)

F19: In Period 2, dark-store website cancellations lost INR 67,504 in order value (80 cancelled out of 168 orders, 47.6%). (Scope: Dark Store + website, Period 2; Source: sql/08_extra_facts.sql)

F20: Period 2 orders outside dark-store website totalled 719 orders, with 41 cancelled (5.7% rate) and INR 31,732 lost. (Scope: Outside dark-store website, Period 2; Source: sql/08_extra_facts.sql)

F21: Across the 4 reliable dark stores, the average website order count per dark store was 35.75 in Period 1 (143 orders) and 40.50 in Period 2 (162 orders). (Scope: Reliable Dark Stores, Period 1 and Period 2; Source: sql/08_extra_facts.sql)

F22: At Vijayawada Central in Period 1, website orders cancelled at 6.5% (4/62) and all other orders cancelled at 0.0% (0/28). (Scope: Vijayawada Central, Period 1; Source: sql/08_extra_facts.sql)

F23: At Vijayawada Central in Period 2, website orders cancelled at 50.0% (31/62) while all other orders cancelled at 6.3% (4/63). (Scope: Vijayawada Central, Period 2; Source: sql/08_extra_facts.sql)

F24: Registered customers who never ordered: NOT IN returns 0 (due to NULL customer_id on 54 unregistered orders), while the right NOT EXISTS count is 47 out of 420 customers. (Scope: All registered customers vs clean orders; Source: sql/06_never_ordered.sql)

F25: Among the 365 registered customers with at least one delivered order, average delivered spend was INR 3,149.15, and 159 customers spent above that average. (Scope: Registered customers with delivered orders; Source: sql/07_high_spenders.sql)

F26: Average rating on rated delivered orders was 3.72 in Period 1 (466 rated) and 3.77 in Period 2 (558 rated). (Scope: Rated delivered orders, Period 1 and Period 2; Source: sql/08_extra_facts.sql)

F27: Exactly 0 cancelled orders have a delivery date filled in. (Scope: All cancelled clean orders; Source: sql/08_extra_facts.sql)

## Reconciliation Check (Every Difference = 0)

1. Period orders to clean total: 700 (P1) + 887 (P2) = 1,587 (Difference: 0)
2. Period delivered to clean delivered: 659 (P1) + 766 (P2) = 1,425 (Difference: 0)
3. Period cancelled to clean cancelled: 41 (P1) + 121 (P2) = 162 (Difference: 0)
4. Period delivered revenue to clean total: 571,318 (P1) + 678,491 (P2) = 1,249,809 (Difference: 0)
5. Period 1 channels to P1 total: 334 (app) + 116 (referral) + 228 (website) + 22 (unregistered) = 700 (Difference: 0)
6. Period 2 channels to P2 total: 452 (app) + 128 (referral) + 275 (website) + 32 (unregistered) = 887 (Difference: 0)
7. Period 2 dark-store website + outside to P2 orders: 168 + 719 = 887 (Difference: 0)
8. Period 2 dark-store website + outside to P2 value lost: 67,504 + 31,732 = 99,236 (Difference: 0)

## Cannot-Answer Table

1. Why did customers or dark-store website orders cancel? Missing: cancellation reason column or website error log.
2. What was the cancellation rate for full-year 2026? Missing: Jan-Jul 2026 and Dec 2026 data (dataset covers 1 Aug-30 Nov 2026 only).
3. What will the cancellation rate be in December 2026? Missing: post-November data and any forecast model.
4. How does another cluster like Bengaluru compare with ours? Missing: data for any city or cluster outside our 9 AP-Telangana stores.
5. Is the store manager responsible for a store's high cancellations? Missing: dispatch logs, staffing sheets, and manager performance audits (stores.manager only holds a name).
6. Did slow deliveries cause the cancellations? Missing: promised ETA, dispatch timestamp, and delivery dates (0 cancelled orders have a delivery date per F27).
7. Which products or out-of-stock items caused cancellations? Missing: item/SKU table and store inventory logs.
8. Did a checkout bug, payment failure, or promo offer cause the spike? Missing: payment status, checkout error log, and promo code column.
9. Is Guntur Brodipet or Warangal Hanamkonda the worst store? Missing: reliable sample size (both have under 20 orders in the period: 6 and 0).
10. What percentage of Period 2 value lost came from dark-store website orders? Missing: that derived percentage is not listed as a verified Fact ID, and the assistant cannot compute new numbers.
