options obs=100; /* cap input rows for the captured run */

/* Sample consumption database standing in for the combined residential raw bill library */
libname conan ".";

data conan.resraw;
  infile datalines dlm='|' dsd truncover;
  length meter_size $8;
  input district_id meter_size $ premise_id use;
  datalines;
2340|5/8|0|22
2340|5/8|2|22
2340|5/8|8|6
2340|3/4|0|1
2340|3/4|2|9
2340|3/4|8|9
2340|1|0|6
2340|1|2|9
2340|1|4|1
2340|1 1/2|0|9
2340|1 1/2|3|31.2
2340|1 1/2|4|1
2360|5/8|0|14.5
2360|5/8|2|9
2360|5/8|8|14.5
2360|3/4|0|14.5
2360|3/4|3|14.5
2360|3/4|4|1
2360|1|0|1
2360|1|2|1
2360|1|8|14.5
2360|1 1/2|0|2
2360|1 1/2|3|6
2360|1 1/2|8|6
2310|5/8|0|22
2310|5/8|2|31.2
2310|5/8|6|6
2310|3/4|0|2
2310|3/4|3|9
2310|3/4|6|31.2
2310|1|0|9
2310|1|4|31.2
2310|1|8|22
2310|1 1/2|0|1
2310|1 1/2|4|31.2
2310|1 1/2|8|6
;
run;
