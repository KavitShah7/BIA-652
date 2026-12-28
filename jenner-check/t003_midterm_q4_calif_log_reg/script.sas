data calif;
  input population pct_over;
datalines;
113389 8.55
689602 16.58
203169 11.36
125941 4.85
281738 14.6
373937 9.42
845509 5.15
137731 4.67
717244 5.37
227271 17.16
198727 7.27
403160 9.96
768484 8.68
388058 6.32
605394 16.85
333581 18.17
664059 13.66
719085 2.86
575970 10.01
30132 7.24
38019 3.51
316426 4.66
63973 9.9
647379 2.54
216318 2.35
514547 4.1
359286 17.07
726389 8.53
694073 3.55
595670 17.53
;
run;

data calif_subset;
	set calif;
	Log_population=log(population);
	Log_pct_over=log(pct_over);
run;
/****** Regression model for pct_over on population****/
proc univariate data=calif_subset normal plot;
	var pct_over population ;
run;
proc reg data=calif_subset;
	title "Regression of pct_over on population";
	model pct_over=population / r;
	output out=output_l h=lev cookd=Cookd dffits=dffit;
run;
/****** Regression model for pct_over on Log_population****/
proc univariate data=calif_subset normal plot;
	var pct_over Log_population ;
run;
proc reg data=calif_subset;
	title "Regression of pct_over Log_population";
	model pct_over=Log_population / r;
	output out=output_l h=lev cookd=Cookd dffits=dffit;
run;
/****** Regression model for Log_pct_over on Log_population****/
proc univariate data=calif_subset normal plot;
	var Log_pct_over Log_population ;
run;
proc reg data=calif_subset;
	title "Regression of Log_pct_over on Log_population";
	model Log_pct_over=Log_population / r;
	output out=output_l h=lev cookd=Cookd dffits=dffit;
run;
quit;
