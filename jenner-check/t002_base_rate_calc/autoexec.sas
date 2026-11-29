options obs=100; /* cap input rows for the captured run */
/* Sample inputs standing in for the Excel workbooks and raw bill libraries the script reads */
data AF;
 infile datalines dlm='|' dsd truncover;
 length bill_date $10 transaction_description $30 rate_schedule_fee_type $6 category $8 account_name $12 district $14 meter_size $5 meter_id $8;
 input bill_id premise_id account_id account_name $ meter_id $ utility_usage days meter_size $ district $ bill_amount tax_amount charge_amount charge_rate transaction_description $ charge_usage journal_amount category $ bill_date $ rate_schedule_fee_type $ number_of_units;
 datalines;
400011|40001|45001|Acct40001|M40001|15|30|5/8|Agua Fria|43.5|0.5|43.5|2.1|Water Basic Service|15|0|BASIC|2019-01-11|R1|4
400012|40001|45001|Acct40001|M40001|55|28|5/8|Agua Fria|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-02-12|R1|1
400021|40002|45002|Acct40002|M40002|70|28|1|Agua Fria|159.0|0.5|159.0|2.1|Water Basic Service|70|0|BASIC|2019-01-11|R2|2
400022|40002|45002|Acct40002|M40002|38|28|1|Agua Fria|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-02-12|R2|1
400031|40003|45003|Acct40003|M40003|3|28|5/8|Agua Fria|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-01-11|R1|4
400032|40003|45003|Acct40003|M40003|24|28|5/8|Agua Fria|62.4|0.5|62.4|2.1|Water Basic Service|24|0|BASIC|2019-02-12|R1|1
400041|40004|45004|Acct40004|M40004|3|20|1|Agua Fria|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-01-11|R2|1
400042|40004|45004|Acct40004|M40004|70|28|1|Agua Fria|159.0|0.5|159.0|2.1|Water Basic Service|70|0|BASIC|2019-02-12|R2|1
400051|40005|45005|Acct40005|M40005|55|28|5/8|Agua Fria|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-01-11|R1|4
400052|40005|45005|Acct40005|M40005|3|30|5/8|Agua Fria|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-02-12|R1|1
400061|40006|45006|Acct40006|M40006|38|30|1|Agua Fria|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-01-11|R2|2
400062|40006|45006|Acct40006|M40006|24|30|1|Agua Fria|62.4|0.5|62.4|2.1|Water Basic Service|24|0|BASIC|2019-02-12|R2|1
;
run;
data HV;
 infile datalines dlm='|' dsd truncover;
 length bill_date $10 transaction_description $30 rate_schedule_fee_type $6 category $8 account_name $12 district $14 meter_size $5 meter_id $8;
 input bill_id premise_id account_id account_name $ meter_id $ utility_usage days meter_size $ district $ bill_amount tax_amount charge_amount charge_rate transaction_description $ charge_usage journal_amount category $ bill_date $ rate_schedule_fee_type $ number_of_units;
 datalines;
520011|52001|57001|Acct52001|M52001|38|31|5/8|Havasu|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-01-11|H1|1
520012|52001|57001|Acct52001|M52001|3|30|5/8|Havasu|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-02-12|H1|2
520021|52002|57002|Acct52002|M52002|3|28|1|Havasu|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-01-11|H2M3F|1
520022|52002|57002|Acct52002|M52002|38|30|1|Havasu|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-02-12|H2M3F|4
520031|52003|57003|Acct52003|M52003|55|20|5/8|Havasu|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-01-11|H1|2
520032|52003|57003|Acct52003|M52003|24|20|5/8|Havasu|62.4|0.5|62.4|2.1|Water Basic Service|24|0|BASIC|2019-02-12|H1|2
520041|52004|57004|Acct52004|M52004|15|30|1|Havasu|43.5|0.5|43.5|2.1|Water Basic Service|15|0|BASIC|2019-01-11|H2M3F|1
520042|52004|57004|Acct52004|M52004|55|30|1|Havasu|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-02-12|H2M3F|1
520051|52005|57005|Acct52005|M52005|38|31|5/8|Havasu|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-01-11|H1|4
520052|52005|57005|Acct52005|M52005|15|20|5/8|Havasu|43.5|0.5|43.5|2.1|Water Basic Service|15|0|BASIC|2019-02-12|H1|2
520061|52006|57006|Acct52006|M52006|38|28|1|Havasu|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-01-11|H2M3F|1
520062|52006|57006|Acct52006|M52006|38|20|1|Havasu|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-02-12|H2M3F|1
;
run;
data PV;
 infile datalines dlm='|' dsd truncover;
 length bill_date $10 transaction_description $30 rate_schedule_fee_type $6 category $8 account_name $12 district $14 meter_size $5 meter_id $8;
 input bill_id premise_id account_id account_name $ meter_id $ utility_usage days meter_size $ district $ bill_amount tax_amount charge_amount charge_rate transaction_description $ charge_usage journal_amount category $ bill_date $ rate_schedule_fee_type $ number_of_units;
 datalines;
100011|10001|15001|Acct10001|M10001|70|31|5/8|Paradise Valley|159.0|0.5|159.0|2.1|Water Basic Service|70|0|BASIC|2019-01-11|P1|1
100012|10001|15001|Acct10001|M10001|24|20|5/8|Paradise Valley|62.4|0.5|62.4|2.1|Water Basic Service|24|0|BASIC|2019-02-12|P1|1
100021|10002|15002|Acct10002|M10002|55|28|3/4|Paradise Valley|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-01-11|P1|2
100022|10002|15002|Acct10002|M10002|15|31|3/4|Paradise Valley|43.5|0.5|43.5|2.1|Water Basic Service|15|0|BASIC|2019-02-12|P1|4
100031|10003|15003|Acct10003|M10003|38|20|5/8|Paradise Valley|91.8|0.5|91.8|2.1|Water Basic Service|38|0|BASIC|2019-01-11|P1|1
100032|10003|15003|Acct10003|M10003|70|28|5/8|Paradise Valley|159.0|0.5|159.0|2.1|Water Basic Service|70|0|BASIC|2019-02-12|P1|2
100041|10004|15004|Acct10004|M10004|24|28|3/4|Paradise Valley|62.4|0.5|62.4|2.1|Water Basic Service|24|0|BASIC|2019-01-11|P1|1
100042|10004|15004|Acct10004|M10004|55|31|3/4|Paradise Valley|127.5|0.5|127.5|2.1|Water Basic Service|55|0|BASIC|2019-02-12|P1|4
100051|10005|15005|Acct10005|M10005|15|20|5/8|Paradise Valley|43.5|0.5|43.5|2.1|Water Basic Service|15|0|BASIC|2019-01-11|P1|2
100052|10005|15005|Acct10005|M10005|3|20|5/8|Paradise Valley|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-02-12|P1|2
100061|10006|15006|Acct10006|M10006|9|28|3/4|Paradise Valley|30.9|0.5|30.9|2.1|Water Basic Service|9|0|BASIC|2019-01-11|P1|4
100062|10006|15006|Acct10006|M10006|3|30|3/4|Paradise Valley|18.3|0.5|18.3|2.1|Water Basic Service|3|0|BASIC|2019-02-12|P1|2
;
run;
data resrates;
 infile datalines dlm='|' dsd truncover;
 length rate $6 meter_size $5 type $8;
 input district_id rate $ meter_size $ type $ base_chrg blk1_amt blk2_amt blk3_amt blk4_amt blk5_amt blk6_amt blk1_chrg blk2_chrg blk3_chrg blk4_chrg blk5_chrg blk6_chrg;
 datalines;
2340|R1|5/8|Res|12.5|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2340|R1|1|Res|21|12|30|60|90|120|150|2.1|2.6|3.2|3.9|4.5|5.0
2340|R2|5/8|Res|13.5|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2340|R2|1|Res|22|12|30|60|90|120|150|2.1|2.6|3.2|3.9|4.5|5.0
2352|H1|5/8|Res|9.0|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2352|H1|1|Res|15|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2352|H2M3F|5/8|Res Apt|9.0|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2352|H2M3F|1|Res Apt|15|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2310|P1|5/8|Res|11.0|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
2310|P1|3/4|Res|16.0|8|20|40|60|80|100|2.1|2.6|3.2|3.9|4.5|5.0
;
run;

libname ep ".";
libname pr ".";
libname sd ".";
