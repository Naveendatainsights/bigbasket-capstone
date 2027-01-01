CLEANING.md

I Imported copy of orders_raw.csv as UTF-8 text in Excel without editing the original file

1.Validation Row (Before and After)

Metric	           Before (Raw)	After (Clean)
Total raw rows	         1621   1587
Non-empty order_value	 1621	1587
Blank order_value	  6	0
Plain numeric order_value 1187	1587
Negative order_value	  5	0
Duplicate order_id rows	  21	0
	
	
Clean orders	        1587
Delivered orders	1425
Cancelled orders	162
Cancellation rate (%)	10.2
Delivered revenue (INR)	1249809
Mean order value (INR)	871.64
Median order value 	596

2.Issue Log and Fix Cards

1. Repeated Rows(order_id)
Count: 21 duplicate rows removed
Rule in words:We have to keep the firt repeted duplicate and remove the others
Formula:** `=COUNTIF($A$2:A2, A2)>1`

2. Prices stored as text (order_value)
Count: 428 raw rows (422 after deduplication) had `₹` or commas
Rule in words: We have to remove the rupee symbol, commas, trim spaces, and turn into a number so than we can aggregate this and use for calculations
Formula=IF(TRIM(F2)="", "", VALUE(TRIM(SUBSTITUTE(SUBSTITUTE(F2, "₹", ""), ",", ""))))

3. City and status spellings (`city`, `status`)
Count: 267 messy city cells and 249 messy status cells (after deduplication)
Rule in words: We have to trim spaces, lowercase the text, and match against a mapping table using VLOOKUP Example: canceled becomes cancelled.
Formulas:=VLOOKUP(LOWER(TRIM(D2)), mappings!$A$2:$B$9, 2, FALSE) and =VLOOKUP(LOWER(TRIM(G2)), mappings!$D$2:$E$4, 2, FALSE)

3.City & Status Mapping Table

 Raw (lowercase)  Clean
raw_city	clean_city		raw_status	clean_status
hyderabad	Hyderabad		delivered	delivered
hyderbad	Hyderabad		cancelled	cancelled
hyd	        Hyderabad		canceled	cancelled
vijayawada	Vijayawada
visakhapatnam	Visakhapatnam
vizag	        Visakhapatnam
guntur	        Guntur
warangal	Warangal

4.Mixed date formats (order_date, delivery_date)


Count: 854 non-ISO date cells across `order\_date` and `delivery\_date` (after deduplication)
Rule in words: We have to keep blanks convert DD/MM/YYYY (day first) and DD-Mon-YYYY into YYYY-MM-DD
Formula:=IF(TRIM(E2)="", "", IF(ISNUMBER(FIND("/", E2)), RIGHT(TRIM(E2),4)&"-"&MID(TRIM(E2),4,2)&"-"&LEFT(TRIM(E2),2), IF(LEN(TRIM(E2))=11, RIGHT(TRIM(E2),4)&"-"&TEXT(MATCH(MID(TRIM(E2),4,3),{"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"},0),"00")&"-"&LEFT(TRIM(E2),2), TRIM(E2))))

5. Bad ratings (rating)
Count: 9 rows (5 zeros and 4 sixes)
Rule in words: We need to be carefully while working with 'NA' values as they are not equal to Zero.
Formula:=IF(TRIM(I2)="", "", IF(AND(VALUE(I2)>=1, VALUE(I2)<=5), VALUE(I2), ""))

6. Impossible or missing values (order_value)
Count:13 rows quarantined (5 negative, 2 above 100,000, 6 blank)
Rule in words:e have to move any row with blank, negative, or >100,000 order_value to a separate Quarantine table instead of deleting it.
Formula:=IF(J2="", "Blank order\_value", IF(J2<0, "Negative order\_value", IF(J2>100000, "Order value above 100,000", "KEEP")))

Quarantine Table (13 Rows)

order_id order_value	order_value_clean
21592	-980	 Negative order_value
21599		 Blank order_value
21589	-420	 Negative order_value
21600		 Blank order_value
21598		 Blank order_value
21588	-1150	 Negative order_value
21591	-760	 Negative order_value
21596		 Blank order_value
21593	9900000	 Order value above 100,000
21590	-2300	 Negative order_value
21595		 Blank order_value
21597		 Blank order_value
21594	9900000	 Order value above 100,000

Control Totals (Clean Data)

Clean orders	        1587
Delivered orders	1425
Cancelled orders	162
Cancellation rate (%)	10.2
Delivered revenue (INR)	1249809
Mean order value (INR)	871.64
Median order value 	596

City by Status Pivot

Count of order_id	Column Labels		
Row Labels	cancelled	delivered	Grand Total
Guntur	           3	         3    	                6
Hyderabad	  68	       575	              643
Vijayawada	  41	       346	              387
Visakhapatnam	  50	       501	              551
Grand Total	  162	      1425	             1587

Row Reconciliation

Clean (1,587) + Quarantined (13) + Duplicates removed (21) = Raw rows (1,621).