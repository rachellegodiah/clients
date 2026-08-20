/* Mock client-registry data, shaped to match the columns clients.sas reads
   via PROC IMPORT (client, PCP, med, eye, A1C, hyperlipidemia, onstatin,
   diabetes) -- the original script imports this from a local XLSX path
   that isn't available here. */
data clients2;
length client $8 PCP $1 med $1 eye $1 A1C $1 hyperlipidemia $3 onstatin $3 diabetes $3;
input client $ PCP $ med $ eye $ A1C $ hyperlipidemia $ onstatin $ diabetes $;
datalines;
C001 Y Y N N Yes no Yes
C002 . . Y Y No no No
C003 Y N N . Yes no Yes
C004 Y Y Y Y No no No
C005 . Y Y Y Yes yes Yes
C006 Y Y . N Yes no Yes
C007 Y Y Y Y No no No
C008 . . N N Yes no Yes
C009 Y Y Y Y Yes yes Yes
C010 Y N Y . No no No
run;

data clients2;
set clients2;
if  (PCP='.') and (med='.') then discharge= 'yes';
else do discharge= 'no';
end;
run;

proc freq data=clients2;
tables discharge;
run;

Proc sort data=clients2;
by discharge;
run;

proc print data=clients2;
by discharge;
ID client;
run;

*removing clients who need discharge;

data clients3;
set clients2;
if (discharge='yes') then delete;
run;

*identifying clients who need eye exam, A1C, or statin;

data clients3;
set clients3;
if (eye='.') then needeye='yes';
else do needeye='no';
end;
run;

data clients3;
set clients3;
if (A1C='.') then needA1C='yes';
else do needA1C='no';
end;
run;

data clients3;
set clients3;
if (hyperlipidemia='Yes') and (onstatin='no') then needstatin='yes';
else do needstatin='no';
end;
run;

proc freq data=clients3;
tables needstatin;
run;

proc freq data=clients3;
tables needeye;
run;

proc freq data=clients3;
tables needA1C;
run;

proc freq data=clients3;
tables diabetes;
run;

proc freq data=clients2;
tables diabetes;
run;

proc freq data=clients3;
run;

proc print data=clients3;
ID Client;
run;
