/* Mock SENIC-style data, shaped to match the columns Mini Project 2.sas
   reads via PROC IMPORT (los, infection, facilities, xray, school, age,
   census, culture, nurses) -- the original script imports this from a
   local CSV path that isn't available here. */
data senic;
input LOS infection facilities XRAY school age census culture nurses;
datalines;
7.13 4.1 43 39.6 15 55.7 233 5.6 261
8.82 1.6 12 63.5 22 58.2 108 4.5 61
9.00 3.0 33 51.7 20 55.9 351 8.1 331
7.90 2.7 19 58.1 12 57.7 143 3.1 171
8.34 5.6 42 41.2 8 51.3 264 11.2 246
8.95 5.5 21 48.5 15 59.1 199 9.7 200
11.20 5.2 12 39.5 20 55.0 90 5.3 88
9.10 3.0 25 45.7 18 56.9 205 3.9 199
9.00 5.5 33 46.9 25 57.9 168 6.4 168
9.29 5.3 35 60.5 27 58.6 214 6.5 231
run;

proc reg data=senic;
model LOS = infection/clb;
run;

proc reg data=senic;
model LOS = facilities xray/clb;
run;

proc reg data=senic;
model LOS = infection facilities xray school/clb;
run;

proc reg data=senic;
model los= age census culture infection nurses xray
/selection=stepwise slstay=0.05 slentry=0.05
details;
run;
quit;
