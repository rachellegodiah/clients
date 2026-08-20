/* Mock inhibition-assay data, shaped to match the columns Run147.sas reads
   via PROC IMPORT (measure_label, expt_timepoint, group_detail,
   measure_mag_value) -- the original script imports this from a local CSV
   path that isn't available here. Mirrors the original's inh3 -> inh4
   filter (measure_label='Donut_Area' and expt_timepoint='48H') before
   both PROC GLM calls. */
data inh3;
length group_detail $12 expt_timepoint $4 measure_label $12;
input group_detail $ expt_timepoint $ measure_label $ measure_mag_value;
datalines;
Control 48H Donut_Area 120.5
Control 48H Donut_Area 118.2
Control 48H Donut_Area 125.1
Treated 48H Donut_Area 88.4
Treated 48H Donut_Area 91.7
Treated 48H Donut_Area 85.9
Control 24H Donut_Area 130.2
Treated 24H Donut_Area 95.3
Control 48H Perimeter 122.8
Treated 48H Donut_Area 89.0
run;

data inh4;
set inh3;
if MEASURE_LABEL= 'Donut_Area' and expt_timepoint= '48H';
run;

proc glm data=inh4;
class group_detail;
model measure_mag_value= group_detail;
run;

proc glm data=inh4;
class group_detail expt_timepoint;
model measure_mag_value= group_detail expt_timepoint /solution e;
lsmeans group_detail / stderr tdiff e;
lsmeans group_detail/ stderr tdiff e om;
run;
