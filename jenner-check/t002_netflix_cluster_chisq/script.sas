data Project_new; set Project;
avgi=mean(of d10_1-d10_9);
mini=min(of d10_1-d10_9);
maxi=max(of d10_1-d10_9);
array p1 d10_1-d10_9;
array p2 new_1-new_9;
do over p2;
if p1>avgi then p2=(p1-avgi)/(maxi-avgi);
if p1<avgi then p2=(p1-avgi)/(avgi-mini);
if p1=avgi then p2=0;
if p1=. then p2=0;
end;
ods graphics on;
proc princomp data=Project_new 
              out=coord_new        /* only needed to demonstate corr(PC, orig vars) */
              plots=(scree profile pattern score);
   var new_1-new_9;  /* or use _NUMERIC_ */
   ID id;                       /* use blank ID to avoid labeling by obs number */
   ods output Eigenvectors=EV;  /* to create loadings plot, output this table */
proc cluster data=coord_new method=ward outtree=tree_new;
var prin1-prin4;
id id;
run;

proc tree; run;

proc tree data=tree_new noprint nclusters=5 out=cluster_new;
id id;
run;

proc sort data=project_new; by id; run;
proc sort data=cluster_new; by id; run;
data project_new_1; merge project_new cluster_new;
by id;
run;

proc freq data=project_new_1;
table sex*cluster / expected chisq;
run;

proc freq data=project_new_1;
table age*cluster / expected chisq;
run;

