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
run;

data project_2Dim_plot;
     set project_new (keep=new_1-new_9);
run;

proc princomp data=project_2Dim_plot n=2
              plots=(Matrix PatternProfile);
run;
title "Loadings Plot";
title2 "Variables Projected onto PC1 and PC2";
proc sgplot data=EV aspect=1;
   vector x=Prin1 y=Prin2 / datalabel=Variable;
   xaxis grid label="Component 1 (18.86%)";
   yaxis grid label="Component 2 (15.12%)";
run;
