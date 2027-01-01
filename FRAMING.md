FRAMING.md

Problem Framing and Hypotheses

Core Question

How much did BigBasket's cancellation rate in the AP–Telangana cluster change between Aug–Sep 2026 and Oct–Nov 2026, and which stores, store types, and customer sign-up channels account for the increase?


Hypotheses

 
1 Overall cancellations went up noticeably in Oct–Nov 2026 compared to Aug–Sep 2026. `orders.order_date`, `orders.status` Compare Period 1 and Period 2 cancellation rates across all clean orders.
2  The Oct–Nov spike is concentrated in a specific store format and sign-up channel rather than spread across the whole cluster.  `stores.store_type`, `customers.sign_up_channel`, `orders.order_date`, `orders.status`. Break down cancellation rates by period, `store_type`, and `sign_up_channel`.
3  App sign-up customers started cancelling more orders in Oct–Nov (Marketing's guess). customers.sign_up_channel, orders.order_date, orders.status. Compare the app channel cancellation rate between Period 1 and Period 2.
4  Vijayawada Central's high Oct–Nov rate is mostly from website orders while its other channels stayed normal. stores.store_name, customers.sign_up_channel, orders.order_date, orders.status. Split Vijayawada Central's Period 2 orders   into website vs. all other channels and compare both rates. 
5  Slow deliveries made customers cancel their orders. None in the dictionary. Cannot test because delivery_date is blank for all cancelled orders and promised_eta, dispatch_time, and cancellation_reason are missing.
6 The Vijayawada Central manager is not managing dispatch properly, leading to its high cancellation rate. None in the dictionary. Cannot test because stores.manager only holds the name, and shift logs, dispatch SLA audits, and cancellation_reason are missing.