options obs=100; /* cap input rows for the captured run */

/* Sample inputs standing in for the Excel workbooks and SAS libraries the script reads */
libname pr "." ;
libname rc "." ;

data pr.resraw;
  input district_id rate $ type $ meter_size $ premise_id month use;
  datalines;
2340 R1 Res 5/8 101 1 4.2
2340 R1 Res 5/8 101 2 9.5
2340 R1 Res 5/8 102 1 14.0
2340 R1 Res 5/8 102 2 22.5
2340 R1 Res 1 103 1 30.0
2340 R1 Res 1 103 2 18.0
2360 R1 Res 5/8 201 1 6.0
2360 R1 Res 5/8 201 2 11.0
2360 R1 Res 5/8 202 1 27.0
2360 R1 Res 5/8 202 2 35.0
2360 R1 Res 1 203 1 12.0
2360 R1 Res 1 203 2 48.0
;
run;

data mock_current;
  input district_id rate $ meter_size $ district $ base_chrg
        blk1_amt blk2_amt blk3_amt blk4_amt blk5_amt blk6_amt
        blk1_chrg blk2_chrg blk3_chrg blk4_chrg blk5_chrg blk6_chrg;
  datalines;
2340 R1 5/8 AF 12.50 8 20 40 60 80 100 2.10 2.60 3.20 3.90 4.50 5.00
2340 R1 1 AF 21.00 12 30 60 90 120 150 2.10 2.60 3.20 3.90 4.50 5.00
2360 R1 5/8 SC 14.00 10 25 45 65 85 105 1.95 2.45 3.05 3.70 4.30 4.90
2360 R1 1 SC 23.50 15 35 65 95 125 155 1.95 2.45 3.05 3.70 4.30 4.90
;
run;

data mock_proposed;
  input district_id meter_size $ pbase_chrg
        pblk1_amt pblk2_amt pblk3_amt pblk4_amt pblk5_amt pblk6_amt
        pblk1_chrg pblk2_chrg pblk3_chrg pblk4_chrg pblk5_chrg pblk6_chrg;
  datalines;
2340 5/8 15.00 8 20 40 60 80 100 2.00 2.70 3.40 4.10 4.80 5.40
2340 1 25.00 12 30 60 90 120 150 2.00 2.70 3.40 4.10 4.80 5.40
2360 5/8 16.50 10 25 45 65 85 105 1.90 2.55 3.25 3.95 4.60 5.20
2360 1 27.00 15 35 65 95 125 155 1.90 2.55 3.25 3.95 4.60 5.20
;
run;
